import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:archive/archive_io.dart' show ZipFileEncoder;
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../data/db.dart';
import '../data/repo.dart';

/// Paket .fhmt = ZIP berisi data.json (seluruh proyek) + photos/ (PRD §8).
const fhmtFormat = 'fhmt';
const fhmtVersion = 2;

class TagConflict {
  final String puId, tagNo, localId;
  final Map<String, dynamic> incoming;
  final List<Map<String, dynamic>> stems, points;
  const TagConflict(this.puId, this.tagNo, this.localId, this.incoming, this.stems, this.points);
}

class ImportResult {
  int added = 0, updated = 0, skipped = 0;
  final List<TagConflict> conflicts = [];
  final List<String> projectIds = [];
}

/// Foto yang ikut paket: nama entri ZIP → berkas sumber.
Map<String, dynamic> _photoOut(Map<String, dynamic> j, Map<String, File> photos) {
  final p = j['photoPath'] as String?;
  if (p == null) return j;
  final f = File(p);
  if (!f.existsSync()) return {...j, 'photoPath': null};
  final name = 'photos/${f.uri.pathSegments.last}';
  photos[name] = f;
  return {...j, 'photoPath': name};
}

/// Penanda hapus pohon (riwayat '*' dengan nilai baru kosong). Nilai lama berisi JSON pohon (dengan puId) sejak v1.1.
bool isTombstone(ChangeLogRow l) => l.targetTable == 'measurements' && l.columnName == '*' && l.newValue == null;

String? _tombstonePu(ChangeLogRow l) {
  try {
    final j = jsonDecode(l.oldValue ?? '');
    return j is Map ? j['puId'] as String? : null;
  } catch (_) {
    return null;
  }
}

Future<(List<int>, Map<String, File>)> _packageData(AppDb db, String projectId) async {
  final photos = <String, File>{};
  final project = await (db.select(db.projects)..where((p) => p.id.equals(projectId))).getSingle();
  final species = await (db.select(db.species)..where((s) => s.projectId.equals(projectId))).get();
  final types = await (db.select(db.damageTypes)..where((s) => s.projectId.equals(projectId))).get();
  final periods = await (db.select(db.periods)..where((s) => s.projectId.equals(projectId))).get();
  final plots = await (db.select(db.plots)..where((s) => s.periodId.isIn(periods.map((e) => e.id)))).get();
  final pus = await (db.select(db.pus)..where((s) => s.plotId.isIn(plots.map((e) => e.id)))).get();
  final weather = await (db.select(db.weatherLogs)..where((s) => s.puId.isIn(pus.map((e) => e.id)))).get();
  final ms = await (db.select(db.measurements)..where((s) => s.puId.isIn(pus.map((e) => e.id)))).get();
  final stems = await (db.select(db.stems)..where((s) => s.measurementId.isIn(ms.map((e) => e.id)))).get();
  final pts = await (db.select(db.damagePoints)..where((s) => s.measurementId.isIn(ms.map((e) => e.id)))).get();
  final baselines = await (db.select(db.baselines)..where((s) => s.projectId.equals(projectId))).get();
  final ids = <String>{
    projectId, ...[species, types, periods, plots, pus, weather, ms, stems, pts, baselines].expand((l) => l.map((e) => (e as dynamic).id as String)),
  };
  final puIds = pus.map((e) => e.id).toSet();
  final logs = (await db.select(db.changeLog).get())
      .where((l) => ids.contains(l.rowId) || (isTombstone(l) && puIds.contains(_tombstonePu(l))))
      .toList();

  final data = {
    'format': fhmtFormat,
    'version': fhmtVersion,
    'projects': [project.toJson()],
    'species': species.map((e) => e.toJson()).toList(),
    'damage_types': types.map((e) => e.toJson()).toList(),
    'periods': periods.map((e) => e.toJson()).toList(),
    'plots': plots.map((e) => e.toJson()).toList(),
    'pus': pus.map((e) => e.toJson()).toList(),
    'weather_logs': weather.map((e) => e.toJson()).toList(),
    'measurements': ms.map((e) => _photoOut(e.toJson(), photos)).toList(),
    'stems': stems.map((e) => e.toJson()).toList(),
    'damage_points': pts.map((e) => _photoOut(e.toJson(), photos)).toList(),
    'baselines': baselines.map((e) => e.toJson()).toList(),
    'change_log': logs.map((e) => e.toJson()).toList(),
  };
  return (utf8.encode(jsonEncode(data)), photos);
}

/// Paket di memori (dipakai test & paket kecil).
Future<List<int>> exportPackage(AppDb db, String projectId) async {
  final (json, photos) = await _packageData(db, projectId);
  final zip = Archive()..addFile(ArchiveFile('data.json', json.length, json));
  for (final e in photos.entries) {
    final b = e.value.readAsBytesSync();
    zip.addFile(ArchiveFile(e.key, b.length, b));
  }
  return ZipEncoder().encode(zip)!;
}

/// Paket langsung ke berkas: foto dialirkan satu per satu, tidak dimuat ke memori sekaligus.
Future<void> exportPackageToFile(AppDb db, String projectId, String path) async {
  final (json, photos) = await _packageData(db, projectId);
  final enc = ZipFileEncoder()..create(path);
  enc.addArchiveFile(ArchiveFile('data.json', json.length, json));
  for (final e in photos.entries) {
    await enc.addFile(e.value, e.key);
  }
  await enc.close();
}

Map<String, dynamic> _photoIn(Map<String, dynamic> j, Archive zip, String photoDir) {
  final p = j['photoPath'] as String?;
  if (p == null || !p.startsWith('photos/')) return {...j, 'photoPath': null};
  final f = zip.findFile(p);
  // Hanya nama berkas yang dipakai: entri "photos/../x" tidak bisa keluar dari photoDir.
  final name = p.split(RegExp(r'[\\/]')).last;
  if (f == null || name.isEmpty || name == '.' || name == '..') return {...j, 'photoPath': null};
  final out = File('$photoDir/$name');
  if (!out.existsSync()) {
    out.parent.createSync(recursive: true);
    out.writeAsBytesSync(f.content as List<int>);
  }
  return {...j, 'photoPath': out.path};
}

String _str(Map<String, dynamic> j, String k) => j[k] as String;

/// Impor & gabung (PRD §8):
/// - proyek, jenis, tipe kerusakan, cuaca, riwayat: dicocokkan per UUID;
/// - periode per nama, plot per kode, PU per kode (di induk yang sama), sehingga struktur
///   yang dibuat terpisah di dua HP menyatu; PU lokal mengambil GPS/status selesai dari paket bila belum ada;
/// - pengukuran: UUID sama → yang lebih baru menang (versi lama + batang + titik ke riwayat);
///   tag sama dengan UUID beda → bentrok untuk dipilih pengguna;
/// - baseline: satu per (proyek, kode plot); yang sudah ada di HP ini dipertahankan.
Future<ImportResult> importPackage(AppDb db, List<int> bytes, {required String photoDir}) async {
  final Archive zip;
  final Map<String, dynamic> data;
  try {
    zip = ZipDecoder().decodeBytes(bytes);
    final f = zip.findFile('data.json');
    if (f == null) throw const FormatException('data.json tidak ada');
    data = jsonDecode(utf8.decode(f.content as List<int>)) as Map<String, dynamic>;
  } on FormatException {
    rethrow;
  } catch (e) {
    throw FormatException('Bukan paket FHM Tagger: $e');
  }
  if (data['format'] != fhmtFormat) throw const FormatException('Bukan paket FHM Tagger');
  final version = data['version'];
  if (version is! int) throw const FormatException('Paket rusak: versi tidak ada');
  if (version > fhmtVersion) throw const FormatException('Versi paket lebih baru dari aplikasi ini; perbarui FHM Tagger');
  try {
    if (version < 2) _upgradeV1(data);
    final r = await _merge(db, data, zip, photoDir);
    // Baseline paket v1 bersatuan lama (LBDS per pohon): dibuang lalu dihitung ulang.
    if (version < 2) await Repo(db, observer: () => '').rebuildBaselines();
    return r;
  } on FormatException {
    rethrow;
  } on TypeError catch (e) {
    throw FormatException('Paket rusak: $e');
  }
}

/// Paket v1 → v2: kolom baru diberi nilai bawaan, baseline dibuang.
void _upgradeV1(Map<String, dynamic> data) {
  data['pus'] = [for (final p in (data['pus'] as List? ?? const [])) {...(p as Map), 'planned': false}];
  data.remove('baselines');
}

Future<ImportResult> _merge(AppDb db, Map<String, dynamic> data, Archive zip, String photoDir) async {
  final r = ImportResult();
  List<Map<String, dynamic>> rows(String k) => [for (final e in (data[k] as List? ?? const [])) Map<String, dynamic>.from(e as Map)];
  final ids = <String, String>{}; // id paket → id lokal
  String m(String id) => ids[id] ?? id;

  Future<bool> exists(String table, String id) async =>
      await db.customSelect('SELECT 1 FROM "$table" WHERE id = ?', variables: [Variable<String>(id)]).getSingleOrNull() != null;

  Future<void> byId<T extends Table, D>(TableInfo<T, D> t, String key, D Function(Map<String, dynamic>) from,
      {String? fk}) async {
    for (var j in rows(key)) {
      if (fk != null) j = {...j, fk: m(_str(j, fk))};
      if (await exists(t.actualTableName, _str(j, 'id'))) {
        r.skipped++;
      } else {
        await db.into(t).insert(from(j) as Insertable<D>);
        r.added++;
      }
    }
  }

  final stemsBy = <String, List<Map<String, dynamic>>>{};
  for (final s in rows('stems')) {
    stemsBy.putIfAbsent(_str(s, 'measurementId'), () => []).add(s);
  }
  final ptsBy = <String, List<Map<String, dynamic>>>{};
  for (final p in rows('damage_points')) {
    ptsBy.putIfAbsent(_str(p, 'measurementId'), () => []).add(_photoIn(p, zip, photoDir));
  }

  Future<void> putChildren(String mid) async {
    for (final s in stemsBy[mid] ?? const []) {
      await db.into(db.stems).insert(Stem.fromJson(s));
    }
    for (final p in ptsBy[mid] ?? const []) {
      await db.into(db.damagePoints).insert(DamagePointRow.fromJson(p));
    }
  }

  await db.transaction(() async {
    r.projectIds.addAll(rows('projects').map((p) => _str(p, 'id')));
    await byId(db.projects, 'projects', Project.fromJson);
    await byId(db.species, 'species', SpeciesRow.fromJson);
    await byId(db.damageTypes, 'damage_types', DamageTypeRow.fromJson);

    for (final j in rows('periods')) {
      final inc = Period.fromJson(j);
      final local = await (db.select(db.periods)..where((p) => p.id.equals(inc.id) | (p.projectId.equals(inc.projectId) & p.name.equals(inc.name))))
          .get();
      if (local.isEmpty) {
        await db.into(db.periods).insert(inc);
        r.added++;
      } else {
        ids[inc.id] = local.firstWhere((p) => p.id == inc.id, orElse: () => local.first).id;
        r.skipped++;
      }
    }
    for (var j in rows('plots')) {
      j = {...j, 'periodId': m(_str(j, 'periodId'))};
      final inc = Plot.fromJson(j);
      final local = await (db.select(db.plots)..where((p) => p.id.equals(inc.id) | (p.periodId.equals(inc.periodId) & p.code.equals(inc.code)))).get();
      if (local.isEmpty) {
        await db.into(db.plots).insert(inc);
        r.added++;
      } else {
        final l = local.firstWhere((p) => p.id == inc.id, orElse: () => local.first);
        ids[inc.id] = l.id;
        if (l.boundaryJson == null && inc.boundaryJson != null) {
          await (db.update(db.plots)..where((p) => p.id.equals(l.id))).write(PlotsCompanion(
              boundaryJson: Value(inc.boundaryJson), gridA: Value(inc.gridA), gridB: Value(inc.gridB), gridAzimuth: Value(inc.gridAzimuth)));
          r.updated++;
        } else {
          r.skipped++;
        }
      }
    }
    final finishedInPackage = <String>{}; // id PU lokal yang di paket berstatus selesai
    for (var j in rows('pus')) {
      j = {...j, 'plotId': m(_str(j, 'plotId'))};
      final inc = Pu.fromJson(j);
      if (inc.finished) finishedInPackage.add(ids[inc.id] ?? inc.id);
      final local = await (db.select(db.pus)..where((p) => p.id.equals(inc.id) | (p.plotId.equals(inc.plotId) & p.code.equals(inc.code)))).get();
      if (local.isEmpty) {
        await db.into(db.pus).insert(inc);
        r.added++;
        continue;
      }
      final l = local.firstWhere((p) => p.id == inc.id, orElse: () => local.first);
      ids[inc.id] = l.id;
      if (inc.finished) finishedInPackage.add(l.id);
      // Titik rencana yang sudah diukur di HP lain: ambil GPS aktual dan pemiliknya.
      final claimed = l.planned && !inc.planned;
      final gps = claimed || (l.lat == null && inc.lat != null);
      final fin = !l.finished && inc.finished;
      final skip = l.skipReason == null &&
          inc.skipReason != null &&
          (await (db.select(db.measurements)..where((m) => m.puId.equals(l.id))).get()).isEmpty;
      if (gps || fin || skip) {
        await (db.update(db.pus)..where((p) => p.id.equals(l.id))).write(PusCompanion(
          lat: gps ? Value(inc.lat) : const Value.absent(),
          lon: gps ? Value(inc.lon) : const Value.absent(),
          accuracyM: gps ? Value(inc.accuracyM) : const Value.absent(),
          finished: fin ? const Value(true) : const Value.absent(),
          planned: claimed ? const Value(false) : const Value.absent(),
          observer: claimed ? Value(inc.observer) : const Value.absent(),
          skipReason: skip ? Value(inc.skipReason) : const Value.absent(),
        ));
        r.updated++;
      } else {
        r.skipped++;
      }
    }
    await byId(db.weatherLogs, 'weather_logs', WeatherLog.fromJson, fk: 'puId');

    // Penanda hapus: lokal (jangan hidupkan lagi) + dari paket (hapus juga di sini bila tidak diubah setelahnya).
    final deletedAt = <String, DateTime>{};
    for (final l in (await db.select(db.changeLog).get()).where(isTombstone)) {
      deletedAt[l.rowId] = l.at;
    }
    final touchedPus = <String>{};
    for (final l in rows('change_log').map(ChangeLogRow.fromJson).where(isTombstone)) {
      final local = await (db.select(db.measurements)..where((x) => x.id.equals(l.rowId))).getSingleOrNull();
      if (local != null && !local.updatedAt.isAfter(l.at)) {
        await (db.delete(db.stems)..where((x) => x.measurementId.equals(local.id))).go();
        await (db.delete(db.damagePoints)..where((x) => x.measurementId.equals(local.id))).go();
        await (db.delete(db.measurements)..where((x) => x.id.equals(local.id))).go();
        touchedPus.add(local.puId);
        r.updated++;
      }
      if (deletedAt[l.rowId] == null || l.at.isAfter(deletedAt[l.rowId]!)) deletedAt[l.rowId] = l.at;
    }
    for (final raw in rows('measurements')) {
      final j = {..._photoIn(raw, zip, photoDir), 'puId': m(_str(raw, 'puId'))};
      final inc = Measurement.fromJson(j);
      final gone = deletedAt[inc.id];
      if (gone != null && !inc.updatedAt.isAfter(gone)) {
        r.skipped++;
        continue;
      }
      final local = await (db.select(db.measurements)..where((x) => x.id.equals(inc.id))).getSingleOrNull();
      if (local == null) {
        final same = await (db.select(db.measurements)..where((x) => x.puId.equals(inc.puId) & x.tagNo.equals(inc.tagNo))).get();
        if (same.isNotEmpty) {
          r.conflicts.add(TagConflict(inc.puId, inc.tagNo, same.first.id, j, stemsBy[inc.id] ?? const [], ptsBy[inc.id] ?? const []));
          continue;
        }
        await db.into(db.measurements).insert(inc);
        await putChildren(inc.id);
        touchedPus.add(inc.puId);
        r.added++;
      } else if (inc.updatedAt.isAfter(local.updatedAt)) {
        await _replaceMeasurement(db, local, inc, () => putChildren(inc.id));
        touchedPus.add(inc.puId);
        r.updated++;
      } else {
        r.skipped++;
      }
    }

    for (var j in rows('baselines')) {
      j = {...j, 'periodId': m(_str(j, 'periodId'))};
      final inc = Baseline.fromJson(j);
      final has = await (db.select(db.baselines)
            ..where((b) => b.id.equals(inc.id) | (b.projectId.equals(inc.projectId) & b.plotCode.equals(inc.plotCode))))
          .get();
      if (has.isEmpty) {
        await db.into(db.baselines).insert(inc);
        r.added++;
      } else {
        r.skipped++;
      }
    }
    await byId(db.changeLog, 'change_log', ChangeLogRow.fromJson);
    // PU yang pohonnya berubah karena impor tetap "selesai" hanya bila paket menyatakannya selesai
    // dan semua pohon PU itu di HP ini berasal dari paket; selain itu dibuka lagi untuk diperiksa ulang.
    final pkgMeasurements = rows('measurements').map((e) => _str(e, 'id')).toSet();
    for (final id in touchedPus) {
      final mine = await (db.select(db.measurements)..where((x) => x.puId.equals(id))).get();
      final ok = finishedInPackage.contains(id) && mine.every((x) => pkgMeasurements.contains(x.id));
      if (!ok) {
        await (db.update(db.pus)..where((p) => p.id.equals(id) & p.finished.equals(true))).write(const PusCompanion(finished: Value(false)));
      }
    }
  });
  return r;
}

Future<String> _snapshot(AppDb db, Measurement m) async => jsonEncode({
      ...m.toJson(),
      'stems': (await (db.select(db.stems)..where((s) => s.measurementId.equals(m.id))).get()).map((e) => e.toJson()).toList(),
      'damagePoints': (await (db.select(db.damagePoints)..where((s) => s.measurementId.equals(m.id))).get()).map((e) => e.toJson()).toList(),
    });

Future<void> _log(AppDb db, String rowId, String? oldValue, String? newValue) => db.into(db.changeLog).insert(ChangeLogCompanion.insert(
    id: const Uuid().v4(), at: DateTime.now(), observer: 'impor paket', targetTable: 'measurements', rowId: rowId,
    columnName: '*', oldValue: Value(oldValue), newValue: Value(newValue)));

Future<void> _replaceMeasurement(AppDb db, Measurement old, Measurement inc, Future<void> Function() children) async {
  final before = await _snapshot(db, old);
  await (db.delete(db.stems)..where((s) => s.measurementId.equals(old.id))).go();
  await (db.delete(db.damagePoints)..where((s) => s.measurementId.equals(old.id))).go();
  await (db.delete(db.measurements)..where((s) => s.id.equals(old.id))).go();
  await db.into(db.measurements).insert(inc);
  await children();
  await _log(db, inc.id, before, await _snapshot(db, inc));
}

/// Selesaikan bentrok tag: pakai versi paket (ganti versi lokal) atau biarkan lokal.
/// Versi yang dibuang selalu tercatat di riwayat.
Future<void> resolveConflict(AppDb db, TagConflict c, {required bool keepIncoming}) async {
  final inc = Measurement.fromJson(c.incoming);
  if (!keepIncoming) {
    await _log(db, inc.id, jsonEncode({...c.incoming, 'stems': c.stems, 'damagePoints': c.points}), null);
    return;
  }
  final local = await (db.select(db.measurements)..where((m) => m.id.equals(c.localId))).getSingle();
  await db.transaction(() async {
    await _replaceMeasurement(db, local, inc, () async {
      for (final s in c.stems) {
        await db.into(db.stems).insert(Stem.fromJson(s));
      }
      for (final p in c.points) {
        await db.into(db.damagePoints).insert(DamagePointRow.fromJson(p));
      }
    });
    await (db.update(db.pus)..where((p) => p.id.equals(inc.puId) & p.finished.equals(true))).write(const PusCompanion(finished: Value(false)));
  });
}
