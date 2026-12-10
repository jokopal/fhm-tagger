import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../core/damage.dart' as core;
import '../core/geo.dart';
import '../core/transect.dart';
import '../core/plot_scoring.dart';
import '../core/pu_summary.dart';
import 'evaluate.dart';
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

  Future<String> createProject({required String name, String? institution, String preset = 'none', String method = 'reklamasi'}) async {
    final id = _id();
    await db.transaction(() async {
      await db.into(db.projects).insert(ProjectsCompanion.insert(
          id: id, name: name, institution: Value(institution), settingsJson: (method == 'fhm' ? const ProjectSettings.fhm() : const ProjectSettings()).toJson(), createdAt: now()));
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

  Future<ProjectSettings> settingsOfPeriod(String periodId) async =>
      settingsOf((await (db.select(db.periods)..where((p) => p.id.equals(periodId))).getSingle()).projectId);

  Future<ProjectSettings> settingsOfPlot(String plotId) async => settingsOf(await _projectIdOfPlot(plotId));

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
    final dup = await (db.select(db.plots)..where((p) => p.periodId.equals(periodId) & p.code.equals(code))).get();
    if (dup.isNotEmpty) throw StateError('Kode plot $code sudah ada di periode ini');
    final id = _id();
    await db.into(db.plots).insert(PlotsCompanion.insert(id: id, periodId: periodId, code: code));
    return id;
  }

  /// Metode FHM: klaster berisi Subplot 1–4; posisi 2–4 dihitung dari pusat Subplot 1.
  Future<String> createCluster(String periodId, String code, {double? lat, double? lon, double? accuracyM}) => db.transaction(() async {
        final plot = await createPlot(periodId, code);
        final centers = (lat == null || lon == null) ? null : subplotCenters(lat, lon);
        for (var i = 0; i < 4; i++) {
          await createPu(plot, '${i + 1}', lat: centers?[i].$1, lon: centers?[i].$2, accuracyM: i == 0 ? accuracyM : null);
        }
        return plot;
      });

  /// Dipanggil saat aplikasi mulai: menyelesaikan pembaruan data setelah naik versi database.
  Future<void> upgradeData() async {
    await db.customSelect('SELECT 1').get(); // buka database (menjalankan migrasi)
    if (!db.needsRebaseline) return;
    await rebuildBaselines();
    db.needsRebaseline = false;
  }

  Future<String> createPu(String plotId, String code, {double? lat, double? lon, double? accuracyM}) async {
    final dup = await (db.select(db.pus)..where((p) => p.plotId.equals(plotId) & p.code.equals(code))).get();
    if (dup.isNotEmpty) throw StateError('Kode PU $code sudah ada di plot ini');
    if ((await settingsOfPlot(plotId)).isFhm && (await _pusOf(plotId)).length >= 4) {
      throw StateError('Klaster FHM hanya berisi 4 subplot');
    }
    final id = _id();
    await db.into(db.pus).insert(PusCompanion.insert(
        id: id, plotId: plotId, code: code, lat: Value(lat), lon: Value(lon), accuracyM: Value(accuracyM),
        startedAt: now(), observer: observer()));
    return id;
  }

  Future<void> addWeather(String puId, String condition) async {
    if (!weatherConditions.contains(condition)) throw ArgumentError('Cuaca harus cerah, berawan, atau mendung');
    await _checkOwner('pus', puId);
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
    await _checkOwner('pus', puId);
    final id = _id();
    final projectId = await projectIdOfPu(puId);
    await db.transaction(() async {
      final pu = await (db.select(db.pus)..where((p) => p.id.equals(puId))).getSingle();
      if (pu.skipReason != null) throw StateError('Plot ditandai non-plot: ${pu.skipReason}');
      if (pu.planned) await _claim(puId);
      // Cek tag ganda di dalam transaksi: dua ketukan cepat tidak bisa sama-sama lolos.
      final dup = await (db.select(db.measurements)..where((m) => m.puId.equals(puId) & m.tagNo.equals(tagNo))).get();
      if (dup.isNotEmpty) throw StateError('Tag $tagNo sudah ada di PU ini');
      await db.into(db.measurements).insert(MeasurementsCompanion.insert(
          id: id, puId: puId, tagNo: tagNo, status: 'alive', diameterMode: 'diameter', observer: observer(), updatedAt: now()));
      await (db.update(db.projects)..where((p) => p.id.equals(projectId))).write(const ProjectsCompanion(locked: Value(true)));
      await _reopen(puId);
    });
    return id;
  }

  // ---------- blok & transek (metode reklamasi) ----------

  Future<void> setBoundary(String plotId, List<(double, double)> polygon) =>
      (db.update(db.plots)..where((p) => p.id.equals(plotId)))
          .write(PlotsCompanion(boundaryJson: Value(jsonEncode([for (final p in polygon) [p.$1, p.$2]]))));

  static List<(double, double)> boundaryOf(Plot plot) => plot.boundaryJson == null
      ? const []
      : [for (final p in jsonDecode(plot.boundaryJson!) as List) ((p[0] as num).toDouble(), (p[1] as num).toDouble())];

  /// Buat titik plot rencana. Titik rencana lama yang masih kosong diganti; plot yang sudah diukur tetap.
  Future<void> createPlannedUnits(String plotId, List<(double, double)> points,
          {required double a, required double b, required double azimuthDeg}) =>
      db.transaction(() async {
        final kept = <String>{};
        for (final pu in await (db.select(db.pus)..where((p) => p.plotId.equals(plotId))).get()) {
          final trees = await (db.select(db.measurements)..where((m) => m.puId.equals(pu.id))).get();
          if (pu.planned && trees.isEmpty && pu.skipReason == null) {
            await (db.delete(db.pus)..where((p) => p.id.equals(pu.id))).go();
          } else {
            kept.add(pu.code);
          }
        }
        var n = 1;
        for (final (lat, lon) in points) {
          while (kept.contains('$n')) {
            n++;
          }
          await db.into(db.pus).insert(PusCompanion.insert(
              id: _id(), plotId: plotId, code: '$n', lat: Value(lat), lon: Value(lon),
              startedAt: now(), observer: observer(), planned: const Value(true)));
          n++;
        }
        await (db.update(db.plots)..where((p) => p.id.equals(plotId)))
            .write(PlotsCompanion(gridA: Value(a), gridB: Value(b), gridAzimuth: Value(azimuthDeg)));
      });

  Future<void> _claim(String puId) => (db.update(db.pus)..where((p) => p.id.equals(puId)))
      .write(PusCompanion(planned: const Value(false), observer: Value(observer()), startedAt: Value(now())));

  /// Pengamat sampai di titik rencana: GPS aktual disimpan dan plot menjadi miliknya.
  Future<void> claimPu(String puId, {required double lat, required double lon, double? accuracyM}) async {
    await _checkOwner('pus', puId);
    await db.transaction(() async {
      await _claim(puId);
      await (db.update(db.pus)..where((p) => p.id.equals(puId)))
          .write(PusCompanion(lat: Value(lat), lon: Value(lon), accuracyM: Value(accuracyM)));
    });
  }

  /// Tandai titik tidak bisa ditanami (jalan, kolam, tebing); null = batalkan.
  Future<void> markSkipped(String puId, String? reason) async {
    if (reason != null && (await (db.select(db.measurements)..where((m) => m.puId.equals(puId))).get()).isNotEmpty) {
      throw StateError('Plot sudah berisi pohon, tidak bisa ditandai non-plot');
    }
    await setField('pus', puId, 'skip_reason', reason);
  }

  /// (jumlah plot terukur, luas blok m², intensitas sampling %).
  Future<(int, double, double)> blockSampling(String plotId) async {
    final settings = await settingsOfPlot(plotId);
    var n = 0;
    for (final pu in await _pusOf(plotId)) {
      if ((await (db.select(db.measurements)..where((m) => m.puId.equals(pu.id))).get()).isNotEmpty) n++;
    }
    final area = polygonAreaM2(boundaryOf(await _plot(plotId)));
    return (n, area, samplingIntensityPct(n, settings.unitAreaM2, area));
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
        final pu = await (db.select(db.pus)..where((x) => x.id.equals(rowId))).getSingle();
        return pu.planned ? null : pu.observer; // titik rencana boleh diambil siapa pun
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

  /// Perubahan data pohon membuka kembali PU yang sudah selesai.
  Future<void> _touch(String? measurementId) async {
    if (measurementId == null) return;
    await (db.update(db.measurements)..where((m) => m.id.equals(measurementId))).write(MeasurementsCompanion(updatedAt: Value(now())));
    await _reopen((await _measurement(measurementId)).puId);
  }

  Future<void> _reopen(String puId) =>
      (db.update(db.pus)..where((p) => p.id.equals(puId) & p.finished.equals(true))).write(const PusCompanion(finished: Value(false)));

  /// Hapus satu pohon beserta batang & titik kerusakannya.
  Future<void> deleteTree(String measurementId) async {
    await _checkOwner('measurements', measurementId);
    final m = await _measurement(measurementId);
    await db.transaction(() async {
      // Nilai lama = isi pohon lengkap (dengan puId): bisa dipulihkan & dibawa paket sebagai penanda hapus.
      final snapshot = jsonEncode({
        ...m.toJson(),
        'stems': (await (db.select(db.stems)..where((s) => s.measurementId.equals(measurementId))).get()).map((e) => e.toJson()).toList(),
        'damagePoints':
            (await (db.select(db.damagePoints)..where((d) => d.measurementId.equals(measurementId))).get()).map((e) => e.toJson()).toList(),
      });
      await (db.delete(db.stems)..where((s) => s.measurementId.equals(measurementId))).go();
      await (db.delete(db.damagePoints)..where((d) => d.measurementId.equals(measurementId))).go();
      await (db.delete(db.measurements)..where((x) => x.id.equals(measurementId))).go();
      await _log('measurements', measurementId, '*', snapshot, null);
      await _reopen(m.puId);
    });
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
    if (table == 'measurements') return deleteTree(rowId);
    final t = _table(table);
    await _checkOwner(table, rowId);
    final mid = await _measurementIdOf(table, rowId);
    await db.transaction(() async {
      await db.customUpdate('DELETE FROM "$table" WHERE id = ?', variables: [Variable<String>(rowId)], updates: {t}, updateKind: UpdateKind.delete);
      await _log(table, rowId, '*', rowId, null);
      await _touch(mid);
    });
  }

  // ---------- evaluasi & skor ----------

  Future<Plot> _plot(String id) => (db.select(db.plots)..where((p) => p.id.equals(id))).getSingle();

  Future<String> _projectIdOfPlot(String plotId) async {
    final plot = await _plot(plotId);
    return (await (db.select(db.periods)..where((p) => p.id.equals(plot.periodId))).getSingle()).projectId;
  }

  /// Semua yang dibutuhkan form satu pohon.
  Future<TreeState> treeState(String measurementId) async {
    final m = await _measurement(measurementId);
    final projectId = await projectIdOfPu(m.puId);
    final types = await damageTypesOf(projectId);
    final settings = await settingsOf(projectId);
    final stems = await (db.select(db.stems)..where((s) => s.measurementId.equals(m.id))..orderBy([(s) => OrderingTerm.asc(s.idx)])).get();
    final pts = await (db.select(db.damagePoints)..where((d) => d.measurementId.equals(m.id))..orderBy([(d) => OrderingTerm.asc(d.idx)])).get();
    final species = await (db.select(db.species)..where((s) => s.projectId.equals(projectId) & s.active.equals(true))).get();
    return TreeState(m, stems, pts, types, settings, species, evaluateMeasurement(m, stems, pts, types, settings));
  }

  /// Evaluasi semua pohon satu PU (urut tag).
  Future<List<(Measurement, TreeEval)>> evaluatePu(String puId) async {
    final projectId = await projectIdOfPu(puId);
    final types = await damageTypesOf(projectId);
    final settings = await settingsOf(projectId);
    final ms = await (db.select(db.measurements)..where((m) => m.puId.equals(puId))).get();
    final out = <(Measurement, TreeEval)>[];
    for (final m in ms) {
      final stems = await (db.select(db.stems)..where((s) => s.measurementId.equals(m.id))).get();
      final pts = await (db.select(db.damagePoints)..where((d) => d.measurementId.equals(m.id))).get();
      out.add((m, evaluateMeasurement(m, stems, pts, types, settings)));
    }
    out.sort((a, b) => _tagOrder(a.$1.tagNo, b.$1.tagNo));
    return out;
  }

  static int _tagOrder(String a, String b) {
    final x = int.tryParse(a), y = int.tryParse(b);
    return (x != null && y != null) ? x.compareTo(y) : a.compareTo(b);
  }

  /// Tandai PU selesai; ditolak bila ada pohon belum lengkap / terhalang.
  Future<void> finishPu(String puId) async {
    await _checkOwner('pus', puId);
    final bad = (await evaluatePu(puId)).where((e) => e.$2.blocking).map((e) => e.$1.tagNo).toList();
    if (bad.isNotEmpty) throw StateError('Pohon belum lengkap: tag ${bad.join(', ')}');
    await setField('pus', puId, 'finished', true);
  }

  /// PU / subplot / plot yang dipakai (tanpa titik non-plot).
  Future<List<Pu>> _pusOf(String plotId) =>
      (db.select(db.pus)..where((p) => p.plotId.equals(plotId) & p.skipReason.isNull())).get();

  Future<List<Plot>> _plotsOfPeriod(String periodId) => (db.select(db.plots)..where((p) => p.periodId.equals(periodId))).get();

  Future<bool> _allFinished(String plotId, {required int minPus}) async {
    final pus = await _pusOf(plotId);
    if (pus.length < minPus) return false;
    for (final p in pus) {
      if (!p.finished) return false;
      final n = await (db.select(db.measurements)..where((m) => m.puId.equals(p.id))).get();
      if (n.isEmpty) return false;
    }
    return true;
  }

  /// FINAL / SEMENTARA. Metode FHM: semua klaster periode harus lengkap (4 subplot), karena saling dibandingkan.
  Future<bool> isPlotFinal(String plotId) async {
    final settings = await settingsOf(await _projectIdOfPlot(plotId));
    if (!settings.isFhm) return _allFinished(plotId, minPus: 1);
    for (final c in await _plotsOfPeriod((await _plot(plotId)).periodId)) {
      if (!await _allFinished(c.id, minPus: 4)) return false;
    }
    return true;
  }

  Future<List<TreeResult>> _results(String puId) async => (await evaluatePu(puId)).map((e) => e.$2.result).whereType<TreeResult>().toList();

  /// Skor plot / klaster. Pohon yang belum lengkap tidak dihitung (skor SEMENTARA).
  /// Metode reklamasi: plot lingkaran dalam satu blok saling dibandingkan.
  /// Metode FHM: klaster dalam satu periode saling dibandingkan; `pus` berisi rincian subplot.
  Future<PlotScore> scorePlotOf(String plotId, {bool absolute = false}) async {
    final plot = await _plot(plotId);
    final projectId = await _projectIdOfPlot(plotId);
    final settings = await settingsOf(projectId);
    PlotBaseline? baseline;
    if (absolute) {
      final row = await _baselineRow(projectId, _baselineKey(settings, plot));
      if (row != null) baseline = baselineFromJson(row.json);
    }
    final subs = <String, PuSummary>{
      for (final pu in await _pusOf(plotId)) pu.code: summarizePu(await _results(pu.id), areaM2: settings.unitAreaM2),
    };
    if (!settings.isFhm) return scorePlot(subs, baseline: baseline);

    final clusters = <String, PuSummary>{};
    for (final c in await _plotsOfPeriod(plot.periodId)) {
      final pus = await _pusOf(c.id);
      if (pus.isEmpty) continue;
      clusters[c.code] = summarizePu([for (final pu in pus) ...await _results(pu.id)], areaM2: pus.length * settings.unitAreaM2);
    }
    final all = scorePlot(clusters, baseline: baseline);
    final me = all.pus[plot.code] ?? const PuScore();
    final detail = clusters.isEmpty ? const <String, PuScore>{} : _subScores(subs, all.tables);
    return PlotScore(detail, me.total, me.cls, all.tables,
        units: all.pus.values.where((u) => u.total != null).length,
        plotProd: me.sProd,
        plotIk: me.sIk?.toDouble(),
        plotVcr: me.sVcr?.toDouble(),
        plotWeakest: me.weakest);
  }

  /// Rincian subplot dinilai dengan tabel kelas klaster (sama-sama per hektare).
  Map<String, PuScore> _subScores(Map<String, PuSummary> subs, PlotBaseline tables) {
    // Subplot hanya bisa dinilai bila tabel untuk kelompok diameternya ada.
    final usable = {
      for (final e in subs.entries)
        if ((e.value.lbdsDbh == null || tables.dbh != null) &&
            (e.value.lbdsDrc == null || tables.drc != null) &&
            (e.value.ik == null || tables.ik != null) &&
            (e.value.vcr == null || tables.vcr != null))
          e.key: e.value,
    };
    return {for (final k in subs.keys) k: const PuScore(), ...scorePlot(usable, baseline: tables).pus};
  }

  String _baselineKey(ProjectSettings s, Plot plot) => s.isFhm ? '*' : plot.code;

  Future<bool> hasBaseline(String plotId) async {
    final projectId = await _projectIdOfPlot(plotId);
    return await _baselineRow(projectId, _baselineKey(await settingsOf(projectId), await _plot(plotId))) != null;
  }

  /// Baseline plot; bila ada lebih dari satu (data lama hasil gabung), yang periodenya paling awal dipakai.
  Future<Baseline?> _baselineRow(String projectId, String plotCode) async {
    final rows = await (db.select(db.baselines)..where((b) => b.projectId.equals(projectId) & b.plotCode.equals(plotCode))).get();
    if (rows.length <= 1) return rows.firstOrNull;
    final periods = {for (final p in await db.select(db.periods).get()) p.id: p.createdAt};
    rows.sort((a, b) => (periods[a.periodId] ?? DateTime(9999)).compareTo(periods[b.periodId] ?? DateTime(9999)));
    return rows.first;
  }

  /// Bekukan tabel kelas periode pertama sebagai baseline (PRD §6.7).
  Future<void> freezeBaselineIfFirst(String plotId) async {
    if (!await isPlotFinal(plotId)) return;
    final plot = await _plot(plotId);
    final projectId = await _projectIdOfPlot(plotId);
    final key = _baselineKey(await settingsOf(projectId), plot);
    if (await _baselineRow(projectId, key) != null) return;
    final s = await scorePlotOf(plotId);
    await db.into(db.baselines).insert(BaselinesCompanion.insert(
        id: _id(), projectId: projectId, plotCode: key, periodId: plot.periodId, json: baselineToJson(s.tables)));
  }

  /// Hitung ulang baseline dari periode final paling awal (setelah satuan LBDS berubah / impor paket lama).
  Future<void> rebuildBaselines() async {
    await db.transaction(() async {
      await db.delete(db.baselines).go();
      final periods = await (db.select(db.periods)..orderBy([(p) => OrderingTerm.asc(p.createdAt)])).get();
      for (final p in periods) {
        for (final plot in await _plotsOfPeriod(p.id)) {
          await freezeBaselineIfFirst(plot.id);
        }
      }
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

class TreeState {
  final Measurement m;
  final List<Stem> stems;
  final List<DamagePointRow> points;
  final Map<String, core.DamageType> types;
  final ProjectSettings settings;
  final List<SpeciesRow> species;
  final TreeEval eval;
  const TreeState(this.m, this.stems, this.points, this.types, this.settings, this.species, this.eval);
}
