import 'dart:io';

import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/data/settings.dart';
import 'package:flutter_test/flutter_test.dart';

Future<(String project, String pu, String m)> seed(Repo repo) async {
  final p = await repo.createProject(name: 'Uji');
  final pu = await repo.createPu(await repo.createPlot(await repo.createPeriod(p, 'S1'), 'A'), '1');
  final m = await repo.createMeasurement(pu, '1');
  return (p, pu, m);
}

void main() {
  test('setField writes value and change log', () async {
    final db = AppDb(NativeDatabase.memory());
    final repo = Repo(db, observer: () => 'A');
    final (_, _, m) = await seed(repo);
    await repo.setField('measurements', m, 'height_m', 12.5);
    final row = await (db.select(db.measurements)..where((x) => x.id.equals(m))).getSingle();
    expect(row.heightM, 12.5);
    final log = await db.select(db.changeLog).get();
    expect(log.single.columnName, 'height_m');
    expect(log.single.oldValue, isNull);
    expect(log.single.newValue, '12.5');
    expect(log.single.observer, 'A');
    await db.close();
  });

  test('field survives db reopen', () async {
    final dir = await Directory.systemTemp.createTemp('fhm');
    final file = File('${dir.path}/t.sqlite');
    var db = AppDb(NativeDatabase(file));
    final (_, _, m) = await seed(Repo(db, observer: () => 'A'));
    await Repo(db, observer: () => 'A').setField('measurements', m, 'dieback', 15.0);
    await db.close();
    db = AppDb(NativeDatabase(file));
    final row = await (db.select(db.measurements)..where((x) => x.id.equals(m))).getSingle();
    expect(row.dieback, 15.0);
    await db.close();
    await dir.delete(recursive: true);
  });

  test('other observer cannot edit', () async {
    final db = AppDb(NativeDatabase.memory());
    final (_, _, m) = await seed(Repo(db, observer: () => 'A'));
    final b = Repo(db, observer: () => 'B');
    await expectLater(b.setField('measurements', m, 'height_m', 3.0), throwsStateError);
    final s = await Repo(db, observer: () => 'A').addStem(m, 10);
    await expectLater(b.setField('stems', s, 'value', 99.0), throwsStateError);
    final row = await (db.select(db.measurements)..where((x) => x.id.equals(m))).getSingle();
    expect(row.heightM, isNull);
    await db.close();
  });

  test('unknown column rejected', () async {
    final db = AppDb(NativeDatabase.memory());
    final repo = Repo(db, observer: () => 'A');
    final (_, _, m) = await seed(repo);
    await expectLater(repo.setField('measurements', m, 'observer', 'B'), throwsArgumentError);
    await expectLater(repo.setField('measurements', m, 'x; DROP TABLE pus', 1), throwsArgumentError);
    await expectLater(repo.setField('projects', m, 'name', 'x'), throwsArgumentError);
    await db.close();
  });

  test('stem and damage limits', () async {
    final db = AppDb(NativeDatabase.memory());
    final repo = Repo(db, observer: () => 'A');
    final p = await repo.createProject(name: 'Uji');
    await repo.updateSettings(p, const ProjectSettings(maxStems: 2));
    final pu = await repo.createPu(await repo.createPlot(await repo.createPeriod(p, 'S1'), 'A'), '1');
    final m = await repo.createMeasurement(pu, '1');
    await repo.addStem(m, 10);
    await repo.addStem(m, 8);
    await expectLater(repo.addStem(m, 5), throwsStateError);
    for (var i = 0; i < 3; i++) {
      await repo.addDamagePoint(m, location: 3, typeCode: '03', severity: 30);
    }
    await expectLater(repo.addDamagePoint(m, location: 3, typeCode: '03', severity: 30), throwsStateError);
    final pts = await db.select(db.damagePoints).get();
    expect(pts.map((e) => e.idx), [0, 1, 2]);
    await repo.deleteRow('damage_points', pts.first.id);
    expect((await db.select(db.damagePoints).get()).length, 2);
    await db.close();
  });
}
