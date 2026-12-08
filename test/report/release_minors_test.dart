import 'dart:io';

import 'package:fhm_tagger/package/fhmt.dart';
import 'package:fhm_tagger/report/csv_writer.dart';
import 'package:fhm_tagger/report/report_data.dart';
import 'package:fhm_tagger/report/tables.dart';
import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

void main() {
  test('metadata carries full PRD 12 attribution', () async {
    final fx = await Fx.create();
    final d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5]));
    final attr = metaTable(d).rows.firstWhere((r) => r[0] == 'Atribusi')[1] as String;
    expect(attr, contains('EMAP, USDA Forest Service & US EPA (1994)'));
    expect(attr, contains('Sekolah Vokasi UGM'));
    expect(attr, contains('Grace'));
    await fx.db.close();
  });

  test('metadata lists damage types with weights', () async {
    final fx = await Fx.create();
    final d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5]));
    final row = metaTable(d).rows.firstWhere((r) => r[0] == 'Tipe kerusakan 03');
    expect(row[1], allOf(contains('Luka terbuka'), contains('ambang ≥ 20'), contains('bobot 1,5'), contains('aktif')));
    await fx.db.close();
  });

  test('pu mortality counts incomplete trees like trend and trend shows status', () async {
    final fx = await Fx.create();
    final pe = await fx.period('S1', [3, 4, 5], finish: false);
    final pu1 = (await (fx.db.select(fx.db.pus)..where((p) => p.code.equals('1'))).getSingle()).id;
    final d1 = await fx.repo.createMeasurement(pu1, '8');
    await fx.repo.setField('measurements', d1, 'status', 'dead'); // tanpa penyebab: belum lengkap
    await fx.repo.createMeasurement(pu1, '9'); // hidup, belum lengkap
    final d = await buildReport(fx.repo, pe);
    final pu = d.pus.firstWhere((p) => p.pu == '1');
    expect(pu.nTotal, 3);
    expect(pu.nDead, 1);
    final tr = d.trend.firstWhere((t) => t.pu == '1');
    expect(pu.mortalityPct, closeTo(tr.mortalityPct!, 1e-9));
    final tt = trendTable(d);
    expect(tt.header, contains('Status'));
    expect(tt.rows.first[tt.header.indexOf('Status')], 'SEMENTARA');
    await fx.db.close();
  });

  test('csv neutralises formula-like text', () {
    expect(csvLine(['=SUM(A1)', '+62 812', '-x', '@a', -3.5, 'biasa']), "'=SUM(A1),'+62 812,'-x,'@a,-3.5,biasa");
  });

  test('package export to file streams and imports back', () async {
    final a = AppDb(NativeDatabase.memory()), b = AppDb(NativeDatabase.memory());
    final ra = Repo(a, observer: () => 'A');
    final p = await ra.createProject(name: 'Uji');
    final pu = await ra.createPu(await ra.createPlot(await ra.createPeriod(p, 'S1'), 'Mawar'), '1');
    await ra.createMeasurement(pu, '1');
    final tmp = await Directory.systemTemp.createTemp('fhmtf');
    final path = '${tmp.path}/x.fhmt';
    await exportPackageToFile(a, p, path);
    final r = await importPackage(b, File(path).readAsBytesSync(), photoDir: tmp.path);
    expect(r.added, greaterThan(0));
    expect((await b.select(b.measurements).get()).length, 1);
    await a.close();
    await b.close();
    await tmp.delete(recursive: true);
  });

  test('tree deleted on one phone is deleted on the other and not resurrected', () async {
    final a = AppDb(NativeDatabase.memory()), b = AppDb(NativeDatabase.memory());
    final ra = Repo(a, observer: () => 'A');
    final rb = Repo(b, observer: () => 'A');
    final p = await ra.createProject(name: 'Uji');
    final pu = await ra.createPu(await ra.createPlot(await ra.createPeriod(p, 'S1'), 'Mawar'), '1');
    final m = await ra.createMeasurement(pu, '1');
    final tmp = await Directory.systemTemp.createTemp('fhmtd');
    await importPackage(b, await exportPackage(a, p), photoDir: tmp.path);
    // B menghapus; paket lama dari A tidak boleh menghidupkannya kembali.
    final old = await exportPackage(a, p);
    await rb.deleteTree(m);
    await importPackage(b, old, photoDir: tmp.path);
    expect(await b.select(b.measurements).get(), isEmpty);
    // Penghapusan di B ikut terbawa ke A.
    await importPackage(a, await exportPackage(b, p), photoDir: tmp.path);
    expect(await a.select(a.measurements).get(), isEmpty);
    await a.close();
    await b.close();
    await tmp.delete(recursive: true);
  });
}
