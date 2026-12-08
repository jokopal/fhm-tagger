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

  Future<Map<String, core.DamageType>> damageTypesOf(String projectId) async {
    final rows = await (db.select(db.damageTypes)..where((d) => d.projectId.equals(projectId) & d.active.equals(true))).get();
    return {
      for (final r in rows)
        r.code: core.DamageType(r.code, r.name, r.threshold, core.SeverityBasis.values.byName(r.basis), r.weight,
            requiresNote: r.requiresNote),
    };
  }
}
