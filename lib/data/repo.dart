import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../core/damage.dart' as core;
import 'db.dart';
import 'settings.dart';

const presetSpecies = {
  'reklamasi_nikel': ['sengon laut', 'sengon buto', 'johar', 'bitti', 'mahoni', 'jambu mete', 'kayu putih', 'salam'],
};

const weatherConditions = {'cerah', 'berawan', 'mendung'};

/// Satu-satunya pintu tulis ke database.
class Repo {
  final AppDb db;
  final String Function() observer;
  final DateTime Function() now;
  final _uuid = const Uuid();

  Repo(this.db, {required this.observer, DateTime Function()? now}) : now = now ?? DateTime.now;

  String _id() => _uuid.v4();

  Future<String> createProject({required String name, String? institution, String preset = 'none'}) async {
    final id = _id();
    await db.transaction(() async {
      await db.into(db.projects).insert(ProjectsCompanion.insert(
          id: id, name: name, institution: Value(institution), settingsJson: const ProjectSettings().toJson(), createdAt: now()));
      for (final t in core.defaultDamageTypes) {
        await db.into(db.damageTypes).insert(DamageTypesCompanion.insert(
            id: _id(), projectId: id, code: t.code, name: t.name, threshold: Value(t.threshold),
            basis: t.basis.name, weight: t.weight, requiresNote: t.requiresNote));
      }
      for (final s in presetSpecies[preset] ?? const <String>[]) {
        await db.into(db.species).insert(SpeciesCompanion.insert(id: _id(), projectId: id, name: s));
      }
    });
    return id;
  }

  Future<Project> project(String id) => (db.select(db.projects)..where((p) => p.id.equals(id))).getSingle();

  Future<ProjectSettings> settingsOf(String projectId) async => ProjectSettings.fromJson((await project(projectId)).settingsJson);

  Future<void> updateSettings(String projectId, ProjectSettings s) async {
    if ((await project(projectId)).locked) throw StateError('Pengaturan terkunci: proyek sudah berisi data pohon');
    await (db.update(db.projects)..where((p) => p.id.equals(projectId))).write(ProjectsCompanion(settingsJson: Value(s.toJson())));
  }

  Future<String> createPeriod(String projectId, String name) async {
    final id = _id();
    await db.into(db.periods).insert(PeriodsCompanion.insert(id: id, projectId: projectId, name: name, createdAt: now()));
    return id;
  }

  Future<String> createPlot(String periodId, String code) async {
    final id = _id();
    await db.into(db.plots).insert(PlotsCompanion.insert(id: id, periodId: periodId, code: code));
    return id;
  }

  Future<String> createPu(String plotId, String code, {double? lat, double? lon, double? accuracyM}) async {
    final id = _id();
    await db.into(db.pus).insert(PusCompanion.insert(
        id: id, plotId: plotId, code: code, lat: Value(lat), lon: Value(lon), accuracyM: Value(accuracyM),
        startedAt: now(), observer: observer()));
    return id;
  }

  Future<void> addWeather(String puId, String condition) async {
    if (!weatherConditions.contains(condition)) throw ArgumentError('Cuaca harus cerah, berawan, atau mendung');
    await db.into(db.weatherLogs).insert(WeatherLogsCompanion.insert(id: _id(), puId: puId, at: now(), condition: condition));
  }

  /// Proyek pemilik sebuah PU.
  Future<String> projectIdOfPu(String puId) async {
    final q = db.select(db.pus).join([
      innerJoin(db.plots, db.plots.id.equalsExp(db.pus.plotId)),
      innerJoin(db.periods, db.periods.id.equalsExp(db.plots.periodId)),
    ])..where(db.pus.id.equals(puId));
    return (await q.getSingle()).readTable(db.periods).projectId;
  }

  Future<String> createMeasurement(String puId, String tagNo) async {
    final dup = await (db.select(db.measurements)..where((m) => m.puId.equals(puId) & m.tagNo.equals(tagNo))).get();
    if (dup.isNotEmpty) throw StateError('Tag $tagNo sudah ada di PU ini');
    final id = _id();
    final projectId = await projectIdOfPu(puId);
    await db.transaction(() async {
      await db.into(db.measurements).insert(MeasurementsCompanion.insert(
          id: id, puId: puId, tagNo: tagNo, status: 'alive', diameterMode: 'diameter', observer: observer(), updatedAt: now()));
      await (db.update(db.projects)..where((p) => p.id.equals(projectId))).write(const ProjectsCompanion(locked: Value(true)));
    });
    return id;
  }

  // ---------- autosave per kolom ----------

  static const _editable = {'plots', 'pus', 'measurements', 'stems', 'damage_points'};
  static const _locked = {'id', 'pu_id', 'measurement_id', 'plot_id', 'period_id', 'project_id', 'observer', 'updated_at'};

  TableInfo _table(String name) {
    if (!_editable.contains(name)) throw ArgumentError('Tabel tidak boleh diubah: $name');
    return db.allTables.firstWhere((t) => t.actualTableName == name);
  }

  Variable _var(Object? v) => switch (v) {
        null => const Variable<String>(null),
        double d => Variable<double>(d),
        int i => Variable<int>(i),
        bool b => Variable<bool>(b),
        DateTime t => Variable<DateTime>(t),
        String s => Variable<String>(s),
        _ => throw ArgumentError('Tipe nilai tidak didukung: ${v.runtimeType}'),
      };

  String? _text(Object? v) => switch (v) {
        null => null,
        DateTime t => t.toIso8601String(),
        _ => v.toString(),
      };

  Future<Measurement> _measurement(String id) => (db.select(db.measurements)..where((m) => m.id.equals(id))).getSingle();

  /// Pengamat pemilik baris; null = belum ada pemilik (bebas diedit).
  Future<String?> _ownerOf(String table, String rowId) async {
    switch (table) {
      case 'measurements':
        return (await _measurement(rowId)).observer;
      case 'stems':
        final s = await (db.select(db.stems)..where((x) => x.id.equals(rowId))).getSingle();
        return (await _measurement(s.measurementId)).observer;
      case 'damage_points':
        final d = await (db.select(db.damagePoints)..where((x) => x.id.equals(rowId))).getSingle();
        return (await _measurement(d.measurementId)).observer;
      case 'pus':
        return (await (db.select(db.pus)..where((x) => x.id.equals(rowId))).getSingle()).observer;
      case 'plots':
        final first = await (db.select(db.pus)..where((x) => x.plotId.equals(rowId))..limit(1)).getSingleOrNull();
        return first?.observer;
    }
    return null;
  }

  Future<void> _checkOwner(String table, String rowId) async {
    final owner = await _ownerOf(table, rowId);
    if (owner != null && owner != observer()) throw StateError('Hanya $owner yang boleh mengubah data ini');
  }

  Future<String?> _measurementIdOf(String table, String rowId) async => switch (table) {
        'measurements' => rowId,
        'stems' => (await (db.select(db.stems)..where((x) => x.id.equals(rowId))).getSingle()).measurementId,
        'damage_points' => (await (db.select(db.damagePoints)..where((x) => x.id.equals(rowId))).getSingle()).measurementId,
        _ => null,
      };

  Future<void> _log(String table, String rowId, String column, String? oldV, String? newV) =>
      db.into(db.changeLog).insert(ChangeLogCompanion.insert(
          id: _id(), at: now(), observer: observer(), targetTable: table, rowId: rowId, columnName: column,
          oldValue: Value(oldV), newValue: Value(newV)));

  Future<void> _touch(String? measurementId) async {
    if (measurementId == null) return;
    await (db.update(db.measurements)..where((m) => m.id.equals(measurementId))).write(MeasurementsCompanion(updatedAt: Value(now())));
  }

  /// Tulis satu kolom langsung ke DB + riwayat (PRD §5, §7). Nama kolom = nama SQL.
  Future<void> setField(String table, String rowId, String column, Object? value) async {
    final t = _table(table);
    if (_locked.contains(column) || !t.$columns.any((c) => c.$name == column)) {
      throw ArgumentError('Kolom tidak boleh diubah: $table.$column');
    }
    await _checkOwner(table, rowId);
    await db.transaction(() async {
      final old = await db.customSelect('SELECT "$column" AS v FROM "$table" WHERE id = ?', variables: [Variable<String>(rowId)]).getSingle();
      await db.customUpdate('UPDATE "$table" SET "$column" = ? WHERE id = ?',
          variables: [_var(value), Variable<String>(rowId)], updates: {t});
      await _log(table, rowId, column, old.data['v']?.toString(), _text(value));
      await _touch(await _measurementIdOf(table, rowId));
    });
  }

  Future<String> addStem(String measurementId, double value) async {
    await _checkOwner('measurements', measurementId);
    final m = await _measurement(measurementId);
    final max = (await settingsOf(await projectIdOfPu(m.puId))).maxStems;
    final existing = await (db.select(db.stems)..where((s) => s.measurementId.equals(measurementId))).get();
    if (existing.length >= max) throw StateError('Maksimal $max batang per pohon');
    final id = _id();
    await db.transaction(() async {
      await db.into(db.stems).insert(StemsCompanion.insert(id: id, measurementId: measurementId, idx: existing.length, value: value));
      await _log('stems', id, 'value', null, value.toString());
      await _touch(measurementId);
    });
    return id;
  }

  Future<String> addDamagePoint(String measurementId, {required int location, required String typeCode, required double severity}) async {
    await _checkOwner('measurements', measurementId);
    final existing = await (db.select(db.damagePoints)..where((d) => d.measurementId.equals(measurementId))).get();
    if (existing.length >= 3) throw StateError('Maksimal 3 titik kerusakan per pohon');
    final used = existing.map((e) => e.idx).toSet();
    final idx = [0, 1, 2].firstWhere((i) => !used.contains(i));
    final id = _id();
    await db.transaction(() async {
      await db.into(db.damagePoints).insert(DamagePointsCompanion.insert(
          id: id, measurementId: measurementId, idx: idx, location: location, typeCode: typeCode, severity: severity));
      await _log('damage_points', id, '*', null, '$location/$typeCode/$severity');
      await _touch(measurementId);
    });
    return id;
  }

  Future<void> deleteRow(String table, String rowId) async {
    final t = _table(table);
    await _checkOwner(table, rowId);
    final mid = table == 'measurements' ? null : await _measurementIdOf(table, rowId);
    await db.transaction(() async {
      await db.customUpdate('DELETE FROM "$table" WHERE id = ?', variables: [Variable<String>(rowId)], updates: {t}, updateKind: UpdateKind.delete);
      await _log(table, rowId, '*', rowId, null);
      await _touch(mid);
    });
  }

  Future<Map<String, core.DamageType>> damageTypesOf(String projectId) async {
    final rows = await (db.select(db.damageTypes)..where((d) => d.projectId.equals(projectId) & d.active.equals(true))).get();
    return {
      for (final r in rows)
        r.code: core.DamageType(r.code, r.name, r.threshold, core.SeverityBasis.values.byName(r.basis), r.weight,
            requiresNote: r.requiresNote),
    };
  }
}
