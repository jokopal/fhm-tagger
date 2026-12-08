import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../data/db.dart';

/// Paket .fhmt = ZIP berisi data.json (seluruh proyek) + photos/ (PRD §8).
const fhmtFormat = 'fhmt';
const fhmtVersion = 1;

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

Map<String, dynamic> _photoOut(Map<String, dynamic> j, Archive zip) {
  final p = j['photoPath'] as String?;
  if (p == null) return j;
  final f = File(p);
  if (!f.existsSync()) return {...j, 'photoPath': null};
  final name = 'photos/${f.uri.pathSegments.last}';
  if (zip.findFile(name) == null) {
    final bytes = f.readAsBytesSync();
    zip.addFile(ArchiveFile(name, bytes.length, bytes));
  }
  return {...j, 'photoPath': name};
}

Future<List<int>> exportPackage(AppDb db, String projectId) async {
  final zip = Archive();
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
  final logs = (await db.select(db.changeLog).get()).where((l) => ids.contains(l.rowId)).toList();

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
    'measurements': ms.map((e) => _photoOut(e.toJson(), zip)).toList(),
    'stems': stems.map((e) => e.toJson()).toList(),
    'damage_points': pts.map((e) => _photoOut(e.toJson(), zip)).toList(),
    'baselines': baselines.map((e) => e.toJson()).toList(),
    'change_log': logs.map((e) => e.toJson()).toList(),
  };
  final json = utf8.encode(jsonEncode(data));
  zip.addFile(ArchiveFile('data.json', json.length, json));
  return ZipEncoder().encode(zip)!;
}

Map<String, dynamic> _photoIn(Map<String, dynamic> j, Archive zip, String photoDir) {
  final p = j['photoPath'] as String?;
  if (p == null || !p.startsWith('photos/')) return j;
  final f = zip.findFile(p);
  if (f == null) return {...j, 'photoPath': null};
  final out = File('$photoDir/${p.substring(7)}');
  if (!out.existsSync()) {
    out.parent.createSync(recursive: true);
    out.writeAsBytesSync(f.content as List<int>);
  }
  return {...j, 'photoPath': out.path};
}

/// Impor & gabung: UUID baru ditambah; pengukuran yang lebih baru menang; tag ganda = bentrok.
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
  if ((data['version'] as int) > fhmtVersion) throw const FormatException('Versi paket lebih baru dari aplikasi ini');

  final r = ImportResult();
  List<Map<String, dynamic>> rows(String k) => (data[k] as List? ?? const []).cast<Map<String, dynamic>>();

  Future<void> insertIfAbsent<T extends Table, D>(TableInfo<T, D> t, String key, D Function(Map<String, dynamic>) from) async {
    for (final j in rows(key)) {
      final row = from(j);
      final exists = await db.customSelect('SELECT 1 FROM "${t.actualTableName}" WHERE id = ?', variables: [Variable<String>(j['id'] as String)]).getSingleOrNull();
      if (exists != null) {
        r.skipped++;
      } else {
        await db.into(t).insert(row as Insertable<D>);
        r.added++;
      }
    }
  }

  final stemsBy = <String, List<Map<String, dynamic>>>{};
  for (final s in rows('stems')) {
    stemsBy.putIfAbsent(s['measurementId'] as String, () => []).add(s);
  }
  final ptsBy = <String, List<Map<String, dynamic>>>{};
  for (final p in rows('damage_points')) {
    ptsBy.putIfAbsent(p['measurementId'] as String, () => []).add(_photoIn(p, zip, photoDir));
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
    r.projectIds.addAll(rows('projects').map((p) => p['id'] as String));
    await insertIfAbsent(db.projects, 'projects', Project.fromJson);
    await insertIfAbsent(db.species, 'species', SpeciesRow.fromJson);
    await insertIfAbsent(db.damageTypes, 'damage_types', DamageTypeRow.fromJson);
    await insertIfAbsent(db.periods, 'periods', Period.fromJson);
    await insertIfAbsent(db.plots, 'plots', Plot.fromJson);
    await insertIfAbsent(db.pus, 'pus', Pu.fromJson);
    await insertIfAbsent(db.weatherLogs, 'weather_logs', WeatherLog.fromJson);

    for (final raw in rows('measurements')) {
      final j = _photoIn(raw, zip, photoDir);
      final inc = Measurement.fromJson(j);
      final local = await (db.select(db.measurements)..where((m) => m.id.equals(inc.id))).getSingleOrNull();
      if (local == null) {
        final same = await (db.select(db.measurements)..where((m) => m.puId.equals(inc.puId) & m.tagNo.equals(inc.tagNo))).getSingleOrNull();
        if (same != null) {
          r.conflicts.add(TagConflict(inc.puId, inc.tagNo, same.id, j, stemsBy[inc.id] ?? const [], ptsBy[inc.id] ?? const []));
          continue;
        }
        await db.into(db.measurements).insert(inc);
        await putChildren(inc.id);
        r.added++;
      } else if (inc.updatedAt.isAfter(local.updatedAt)) {
        await _replaceMeasurement(db, local, inc, () => putChildren(inc.id));
        r.updated++;
      } else {
        r.skipped++;
      }
    }

    await insertIfAbsent(db.baselines, 'baselines', Baseline.fromJson);
    await insertIfAbsent(db.changeLog, 'change_log', ChangeLogRow.fromJson);
  });
  return r;
}

Future<void> _replaceMeasurement(AppDb db, Measurement old, Measurement inc, Future<void> Function() children) async {
  await (db.delete(db.stems)..where((s) => s.measurementId.equals(old.id))).go();
  await (db.delete(db.damagePoints)..where((s) => s.measurementId.equals(old.id))).go();
  await (db.delete(db.measurements)..where((s) => s.id.equals(old.id))).go();
  await db.into(db.measurements).insert(inc);
  await children();
  await db.into(db.changeLog).insert(ChangeLogCompanion.insert(
      id: const Uuid().v4(), at: DateTime.now(), observer: 'impor paket', targetTable: 'measurements', rowId: inc.id,
      columnName: '*', oldValue: Value(jsonEncode(old.toJson())), newValue: Value(jsonEncode(inc.toJson()))));
}

/// Selesaikan bentrok tag: pakai versi paket (ganti versi lokal) atau biarkan lokal.
Future<void> resolveConflict(AppDb db, TagConflict c, {required bool keepIncoming}) async {
  if (!keepIncoming) return;
  final local = await (db.select(db.measurements)..where((m) => m.id.equals(c.localId))).getSingle();
  final inc = Measurement.fromJson(c.incoming);
  await db.transaction(() => _replaceMeasurement(db, local, inc, () async {
        for (final s in c.stems) {
          await db.into(db.stems).insert(Stem.fromJson(s));
        }
        for (final p in c.points) {
          await db.into(db.damagePoints).insert(DamagePointRow.fromJson(p));
        }
      }));
}
