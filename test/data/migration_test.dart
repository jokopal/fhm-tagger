import 'dart:io';

import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:flutter_test/flutter_test.dart';

import 'plot_service_test.dart' show fullTree;

void main() {
  test('v1 database upgrades with data intact and baselines rebuilt per hectare', () async {
    final dir = await Directory.systemTemp.createTemp('mig');
    final file = File('${dir.path}/a.sqlite');
    var db = AppDb(NativeDatabase(file));
    var repo = Repo(db, observer: () => 'A');
    final pl = await repo.createPlot(await repo.createPeriod(await repo.createProject(name: 'Uji'), 'S1'), 'Mawar');
    final pu = await repo.createPu(pl, '1');
    await fullTree(repo, pu, '1', 5);
    await repo.finishPu(pu);
    await repo.freezeBaselineIfFirst(pl);
    // jadikan seperti database v1.1
    for (final c in ['pus.planned', 'pus.skip_reason', 'plots.boundary_json', 'plots.grid_a', 'plots.grid_b', 'plots.grid_azimuth',
      'measurements.measure_point', 'measurements.measure_height_m']) {
      final p = c.split('.');
      await db.customStatement('ALTER TABLE ${p[0]} DROP COLUMN ${p[1]}');
    }
    await db.customStatement("UPDATE baselines SET json = 'lama'");
    await db.customStatement('PRAGMA user_version = 1');
    await db.close();

    db = AppDb(NativeDatabase(file));
    repo = Repo(db, observer: () => 'A');
    await repo.upgradeData();
    expect((await db.select(db.measurements).get()).length, 1);
    expect((await db.select(db.pus).get()).single.planned, isFalse);
    expect((await db.select(db.baselines).get()).single.json, isNot('lama'));
    expect((await repo.scorePlotOf(pl, absolute: true)).tables.drc!.max, closeTo(0.11664, 1e-4));
    await db.close();
    await dir.delete(recursive: true);
  });

  test('createCluster makes four subplots with computed positions', () async {
    final db = AppDb(NativeDatabase.memory());
    final repo = Repo(db, observer: () => 'A');
    final pe = await repo.createPeriod(await repo.createProject(name: 'Uji', method: 'fhm'), 'S1');
    await repo.createCluster(pe, 'K1', lat: -3.5, lon: 122.1, accuracyM: 4);
    final pus = await db.select(db.pus).get();
    expect(pus.map((p) => p.code), ['1', '2', '3', '4']);
    expect(pus[1].lat, closeTo(-3.499671, 1e-6));
    await db.close();
  });
}
