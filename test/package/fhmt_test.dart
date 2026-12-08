import 'dart:io';

import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/package/fhmt.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
