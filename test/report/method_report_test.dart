import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/package/fhmt.dart';
import 'package:fhm_tagger/report/report_data.dart';
import 'package:fhm_tagger/report/tables.dart';
import 'package:flutter_test/flutter_test.dart';

import '../data/plot_service_test.dart' show fullTree;

const square = [(-3.5, 122.1), (-3.5, 122.101), (-3.499, 122.101), (-3.499, 122.1)];

Future<(AppDb, Repo, String project, String period, String block)> blockDb() async {
  final db = AppDb(NativeDatabase.memory());
  final repo = Repo(db, observer: () => 'A');
  final p = await repo.createProject(name: 'Uji');
  final pe = await repo.createPeriod(p, 'S1');
  final bl = await repo.createPlot(pe, 'B1');
  await repo.setBoundary(bl, square);
  await repo.createPlannedUnits(bl, [(-3.4995, 122.1005), (-3.4993, 122.1005), (-3.4991, 122.1005)], a: 32, b: 32, azimuthDeg: 90);
  final pus = await db.select(db.pus).get();
  await fullTree(repo, pus[0].id, '1', 5);
  await repo.finishPu(pus[0].id);
  await repo.markSkipped(pus[1].id, 'jalan tambang');
  await repo.freezeBaselineIfFirst(bl);
  return (db, repo, p, pe, bl);
}

void main() {
  test('report lists method, spacing, intensity, non-plot; skips unvisited points', () async {
    final (db, repo, _, pe, _) = await blockDb();
    final d = await buildReport(repo, pe);
    final meta = {for (final r in metaTable(d).rows) r[0] as String: '${r[1]}'};
    expect(meta['Metode plot'], 'FHM penyesuaian reklamasi');
    expect(meta['Jari-jari unit (m)'], '7,32');
    expect(meta['Blok B1 · jarak a × b (m)'], '32 × 32');
    expect(meta['Blok B1 · intensitas sampling'], contains('%'));
    expect(meta['Non-plot B1/2'], 'jalan tambang');
    expect(d.pus.map((p) => p.pu), ['1']);
    expect(puTable(d).header, contains('LBDS DRC (m²/ha)'));
    await db.close();
  });

  test('package v2 round trip keeps boundary and skip reason', () async {
    final (a, _, p, _, _) = await blockDb();
    final b = AppDb(NativeDatabase.memory());
    final tmp = await Directory.systemTemp.createTemp('v2');
    await importPackage(b, await exportPackage(a, p), photoDir: tmp.path);
    expect((await b.select(b.plots).get()).single.boundaryJson, isNotNull);
    expect((await b.select(b.pus).get()).map((x) => x.skipReason), contains('jalan tambang'));
    await a.close();
    await b.close();
    await tmp.delete(recursive: true);
  });

  test('v1 package imports and baselines are rebuilt', () async {
    final (a, _, p, _, _) = await blockDb();
    final zip = ZipDecoder().decodeBytes(await exportPackage(a, p));
    final data = jsonDecode(utf8.decode(zip.findFile('data.json')!.content as List<int>)) as Map<String, dynamic>;
    data['version'] = 1;
    for (final x in data['pus'] as List) {
      (x as Map).remove('planned');
      x.remove('skipReason');
    }
    for (final x in data['plots'] as List) {
      for (final k in ['boundaryJson', 'gridA', 'gridB', 'gridAzimuth']) {
        (x as Map).remove(k);
      }
    }
    for (final x in data['measurements'] as List) {
      (x as Map).remove('measurePoint');
      x.remove('measureHeightM');
    }
    for (final x in data['baselines'] as List) {
      (x as Map)['json'] = '{"dbh":null,"drc":{"min":0.002,"max":0.002,"ascending":true},"ik":null,"vcr":null}';
    }
    final json = utf8.encode(jsonEncode(data));
    final old = ZipEncoder().encode(Archive()..addFile(ArchiveFile('data.json', json.length, json)))!;
    final b = AppDb(NativeDatabase.memory());
    final tmp = await Directory.systemTemp.createTemp('v1');
    await importPackage(b, old, photoDir: tmp.path);
    expect((await b.select(b.measurements).get()).length, 1);
    expect((await b.select(b.baselines).get()).every((x) => !x.json.contains('0.002,"max":0.002')), isTrue);
    await a.close();
    await b.close();
    await tmp.delete(recursive: true);
  });
}
