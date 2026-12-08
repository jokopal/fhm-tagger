import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('creates all tables in memory', () async {
    final db = AppDb(NativeDatabase.memory());
    final now = DateTime(2026, 12, 8);
    await db.into(db.projects).insert(ProjectsCompanion.insert(id: 'p', name: 'Proyek', settingsJson: '{}', createdAt: now));
    await db.into(db.species).insert(SpeciesCompanion.insert(id: 's', projectId: 'p', name: 'Johar'));
    await db.into(db.damageTypes).insert(DamageTypesCompanion.insert(
        id: 'd', projectId: 'p', code: '01', name: 'Kanker', basis: 'circumference', weight: 1.9, requiresNote: false));
    await db.into(db.periods).insert(PeriodsCompanion.insert(id: 'pe', projectId: 'p', name: '2026-S2', createdAt: now));
    await db.into(db.plots).insert(PlotsCompanion.insert(id: 'pl', periodId: 'pe', code: 'Mawar'));
    await db.into(db.pus).insert(PusCompanion.insert(id: 'pu', plotId: 'pl', code: '1', startedAt: now, observer: 'A'));
    await db.into(db.weatherLogs).insert(WeatherLogsCompanion.insert(id: 'w', puId: 'pu', at: now, condition: 'cerah'));
    await db.into(db.measurements).insert(MeasurementsCompanion.insert(
        id: 'm', puId: 'pu', tagNo: '1', status: 'alive', diameterMode: 'diameter', observer: 'A', updatedAt: now));
    await db.into(db.stems).insert(StemsCompanion.insert(id: 'st', measurementId: 'm', idx: 0, value: 15));
    await db.into(db.damagePoints).insert(
        DamagePointsCompanion.insert(id: 'dp', measurementId: 'm', idx: 0, location: 3, typeCode: '03', severity: 35));
    await db.into(db.baselines).insert(BaselinesCompanion.insert(id: 'b', projectId: 'p', plotCode: 'Mawar', periodId: 'pe', json: '{}'));
    await db.into(db.changeLog).insert(ChangeLogCompanion.insert(
        id: 'c', at: now, observer: 'A', targetTable: 'measurements', rowId: 'm', columnName: 'heightM'));

    for (final t in db.allTables) {
      final n = await db.customSelect('SELECT COUNT(*) AS n FROM ${t.actualTableName}').getSingle();
      expect(n.read<int>('n'), 1, reason: t.actualTableName);
    }
    expect(db.allTables.length, 12);
    await db.close();
  });
}
