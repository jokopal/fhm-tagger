import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/package/fhmt.dart';
import 'package:flutter_test/flutter_test.dart';

import '../report/fixtures.dart' show fullTree;

class Side {
  final AppDb db = AppDb(NativeDatabase.memory());
  late final Repo repo;
  DateTime clock = DateTime(2026, 12, 8, 9);
  Side(String observer) {
    repo = Repo(db, observer: () => observer, now: () => clock = clock.add(const Duration(minutes: 1)));
  }
}

Future<Map<String, int>> counts(AppDb db) async => {
      for (final t in db.allTables)
        t.actualTableName: (await db.customSelect('SELECT COUNT(*) AS n FROM ${t.actualTableName}').getSingle()).read<int>('n'),
    };

void main() {
  late Side a, b;
  late String project, pu;
  late Directory tmp;
  setUp(() async {
    a = Side('A');
    b = Side('A');
    tmp = await Directory.systemTemp.createTemp('fhmt');
    project = await a.repo.createProject(name: 'Uji', preset: 'reklamasi_nikel');
    pu = await a.repo.createPu(await a.repo.createPlot(await a.repo.createPeriod(project, 'S1'), 'Mawar'), '1');
  });
  tearDown(() async {
    await a.db.close();
    await b.db.close();
    await tmp.delete(recursive: true);
  });

  test('export then import into empty db reproduces rows', () async {
    final m = await a.repo.createMeasurement(pu, '1');
    await a.repo.setField('measurements', m, 'height_m', 7.0);
    await a.repo.addStem(m, 15);
    final dp = await a.repo.addDamagePoint(m, location: 3, typeCode: '03', severity: 35);
    final photo = File('${tmp.path}/x.jpg')..writeAsBytesSync([1, 2, 3]);
    await a.repo.setField('damage_points', dp, 'photo_path', photo.path);
    final bytes = await exportPackage(a.db, project);
    final r = await importPackage(b.db, bytes, photoDir: '${tmp.path}/in');
    expect(r.conflicts, isEmpty);
    expect(await counts(b.db), await counts(a.db));
    final p = await b.db.select(b.db.damagePoints).getSingle();
    expect(File(p.photoPath!).readAsBytesSync(), [1, 2, 3]);
    expect((await b.db.select(b.db.measurements).getSingle()).heightM, 7);
  });

  test('import same package twice is idempotent', () async {
    await a.repo.createMeasurement(pu, '1');
    final bytes = await exportPackage(a.db, project);
    await importPackage(b.db, bytes, photoDir: tmp.path);
    final before = await counts(b.db);
    final r = await importPackage(b.db, bytes, photoDir: tmp.path);
    expect(r.added, 0);
    expect(r.updated, 0);
    expect(await counts(b.db), before);
  });

  test('newer updatedAt wins and old goes to change log', () async {
    final m = await a.repo.createMeasurement(pu, '1');
    await a.repo.addStem(m, 10);
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    await a.repo.setField('measurements', m, 'height_m', 9.0);
    final stems = await a.db.select(a.db.stems).get();
    await a.repo.deleteRow('stems', stems.single.id);
    await a.repo.addStem(m, 12);
    final logBefore = (await b.db.select(b.db.changeLog).get()).length;
    final r = await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    expect(r.updated, 1);
    expect((await b.db.select(b.db.measurements).getSingle()).heightM, 9);
    expect((await b.db.select(b.db.stems).get()).map((s) => s.value), [12]);
    final log = await b.db.select(b.db.changeLog).get();
    expect(log.length, greaterThan(logBefore));
    expect(log.any((l) => l.rowId == m && l.columnName == '*' && l.oldValue != null && l.newValue != null), isTrue);
  });

  test('older incoming ignored', () async {
    final m = await a.repo.createMeasurement(pu, '1');
    final old = await exportPackage(a.db, project);
    await importPackage(b.db, old, photoDir: tmp.path);
    b.clock = DateTime(2027, 1, 1);
    await b.repo.setField('measurements', m, 'height_m', 5.0);
    final r = await importPackage(b.db, old, photoDir: tmp.path);
    expect(r.updated, 0);
    expect((await b.db.select(b.db.measurements).getSingle()).heightM, 5);
  });

  test('same tag different uuid reported as conflict', () async {
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    await a.repo.createMeasurement(pu, '1');
    await b.repo.createMeasurement(pu, '1');
    final r = await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    expect(r.conflicts.length, 1);
    expect(r.conflicts.single.tagNo, '1');
    expect((await b.db.select(b.db.measurements).get()).length, 1);
  });

  test('resolve conflict keep incoming', () async {
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    final ma = await a.repo.createMeasurement(pu, '1');
    await a.repo.addStem(ma, 11);
    final mb = await b.repo.createMeasurement(pu, '1');
    await b.repo.addStem(mb, 22);
    final r = await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    await resolveConflict(b.db, r.conflicts.single, keepIncoming: true);
    final ms = await b.db.select(b.db.measurements).get();
    expect(ms.single.id, ma);
    expect((await b.db.select(b.db.stems).get()).map((s) => s.value), [11]);
  });

  test('not a package rejected', () async {
    await expectLater(importPackage(b.db, [1, 2, 3], photoDir: tmp.path), throwsFormatException);
  });

  test('replaced version logged with its stems', () async {
    final m = await a.repo.createMeasurement(pu, '1');
    await a.repo.addStem(m, 10);
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    final st = await a.db.select(a.db.stems).getSingle();
    await a.repo.setField('stems', st.id, 'value', 13.0);
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    final log = (await b.db.select(b.db.changeLog).get()).where((l) => l.columnName == '*').single;
    final old = jsonDecode(log.oldValue!) as Map<String, dynamic>;
    expect((old['stems'] as List).single['value'], 10);
  });

  test('baselines from two phones do not duplicate', () async {
    final p2 = await a.repo.createProject(name: 'Bersama');
    await importPackage(b.db, await exportPackage(a.db, p2), photoDir: tmp.path);
    // Tiap HP membuat periode/plot sendiri (kode sama), mengisi PU masing-masing, lalu membekukan baseline.
    Future<String> work(Side s, String puCode, double drc) async {
      final plot = await s.repo.createPlot(await s.repo.createPeriod(p2, 'S1'), 'Mawar');
      final u = await s.repo.createPu(plot, puCode);
      await fullTree(s.repo, u, '1', drc);
      await s.repo.finishPu(u);
      await s.repo.freezeBaselineIfFirst(plot);
      return plot;
    }

    await work(a, '1', 3);
    final plotB = await work(b, '2', 5);
    expect((await b.db.select(b.db.baselines).get()).length, 1);
    expect((await a.db.select(a.db.baselines).get()).length, 1);
    await importPackage(b.db, await exportPackage(a.db, p2), photoDir: tmp.path);
    expect((await b.db.select(b.db.baselines).get()).length, 1);
    expect(await b.repo.hasBaseline(plotB), isTrue);
    expect((await b.db.select(b.db.pus).get()).where((p) => p.plotId == plotB).length, 2);
  });

  test('duplicate baseline rows tolerated', () async {
    final plot = (await a.db.select(a.db.plots).getSingle()).id;
    await fullTree(a.repo, pu, '1', 3);
    await a.repo.finishPu(pu);
    await a.repo.freezeBaselineIfFirst(plot);
    final bl = await a.db.select(a.db.baselines).getSingle();
    await a.db.into(a.db.baselines).insert(bl.copyWith(id: 'dup'));
    expect(await a.repo.hasBaseline(plot), isTrue);
    expect((await a.repo.scorePlotOf(plot, absolute: true)).plotTotal, isNotNull);
  });

  test('same period plot pu created on both phones merged by name and code', () async {
    final base = await exportPackage(a.db, project);
    await importPackage(b.db, base, photoDir: tmp.path);
    // HP B membuat periode/plot/PU dengan nama & kode sama secara terpisah.
    final pb = await b.repo.createPu(await b.repo.createPlot(await b.repo.createPeriod(project, 'S2'), 'Melati'), '9');
    final pa = await a.repo.createPu(await a.repo.createPlot(await a.repo.createPeriod(project, 'S2'), 'Melati'), '9');
    await a.repo.createMeasurement(pa, '7');
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    expect((await b.db.select(b.db.periods).get()).where((p) => p.name == 'S2').length, 1);
    expect((await b.db.select(b.db.plots).get()).where((p) => p.code == 'Melati').length, 1);
    expect((await b.db.select(b.db.pus).get()).where((p) => p.code == '9').length, 1);
    expect((await b.db.select(b.db.measurements).getSingle()).puId, pb);
  });

  test('pu finished and gps on other phone merged', () async {
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    await (a.db.update(a.db.pus)..where((p) => p.id.equals(pu))).write(const PusCompanion(lat: Value(-3.5), lon: Value(122.1)));
    await fullTree(a.repo, pu, '1', 3);
    await a.repo.finishPu(pu);
    await importPackage(b.db, await exportPackage(a.db, project), photoDir: tmp.path);
    final p = await b.db.select(b.db.pus).getSingle();
    expect(p.finished, isTrue);
    expect(p.lat, -3.5);
  });

  test('photo entry with path traversal stays inside photo dir', () async {
    final m = await a.repo.createMeasurement(pu, '1');
    final dp = await a.repo.addDamagePoint(m, location: 3, typeCode: '03', severity: 35);
    final photo = File('${tmp.path}/x.jpg')..writeAsBytesSync([1, 2, 3]);
    await a.repo.setField('damage_points', dp, 'photo_path', photo.path);
    final zip = ZipDecoder().decodeBytes(await exportPackage(a.db, project));
    final data = jsonDecode(utf8.decode(zip.findFile('data.json')!.content as List<int>)) as Map<String, dynamic>;
    (data['damage_points'] as List).single['photoPath'] = 'photos/../../evil.jpg';
    final out = Archive();
    final js = utf8.encode(jsonEncode(data));
    out.addFile(ArchiveFile('data.json', js.length, js));
    out.addFile(ArchiveFile('photos/../../evil.jpg', 3, [9, 9, 9]));
    final dir = Directory('${tmp.path}/a/b/in')..createSync(recursive: true);
    await importPackage(b.db, ZipEncoder().encode(out)!, photoDir: dir.path);
    expect(File('${tmp.path}/a/evil.jpg').existsSync(), isFalse);
    final p = (await b.db.select(b.db.damagePoints).getSingle()).photoPath;
    expect(p == null || File(p).parent.path == dir.path, isTrue);
  });

  test('malformed data json rejected as format error', () async {
    final out = Archive();
    final js = utf8.encode(jsonEncode({'format': 'fhmt', 'projects': 5}));
    out.addFile(ArchiveFile('data.json', js.length, js));
    await expectLater(importPackage(b.db, ZipEncoder().encode(out)!, photoDir: tmp.path), throwsFormatException);
  });

  test('concurrent create of same tag yields one tree', () async {
    final r = await Future.wait([
      a.repo.createMeasurement(pu, '1').then((_) => true, onError: (_) => false),
      a.repo.createMeasurement(pu, '1').then((_) => true, onError: (_) => false),
    ]);
    expect(r.where((x) => x).length, 1);
    expect((await a.db.select(a.db.measurements).get()).length, 1);
  });
}
