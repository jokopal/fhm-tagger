import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import '../data/repo.dart';
import '../package/fhmt.dart';
import 'csv_writer.dart';
import 'pdf_writer.dart';
import 'report_data.dart';
import 'shp_writer.dart';
import 'xlsx_writer.dart';

enum ExportKind { pdf, xlsx, csv, shp, fhmt }

String safeName(String s) => s.replaceAll(RegExp(r'[^A-Za-z0-9_-]+'), '_');

List<int> _zip(Map<String, List<int>> files) {
  final a = Archive();
  for (final e in files.entries) {
    a.addFile(ArchiveFile(e.key, e.value.length, e.value));
  }
  return ZipEncoder().encode(a)!;
}

/// Tulis satu berkas ekspor ke [dir]; kembalikan path-nya.
Future<String> exportFile(Repo repo, String periodId, ExportKind kind, String dir,
    {Future<ByteData> Function(String asset)? loadFont}) async {
  final db = repo.db;
  final period = await (db.select(db.periods)..where((p) => p.id.equals(periodId))).getSingle();
  final project = await repo.project(period.projectId);
  final stamp = repo.now().toIso8601String().substring(0, 10).replaceAll('-', '');
  final base = 'FHM_${safeName(project.name)}_${safeName(period.name)}_$stamp';
  late final String name;
  late final List<int> bytes;
  if (kind == ExportKind.fhmt) {
    // Paket dialirkan langsung ke berkas (foto bisa banyak).
    Directory(dir).createSync(recursive: true);
    final path = '$dir/FHM_${safeName(project.name)}_$stamp.fhmt';
    await exportPackageToFile(db, project.id, path);
    return path;
  } else {
    final d = await buildReport(repo, periodId);
    switch (kind) {
      case ExportKind.pdf:
        name = '$base.pdf';
        bytes = await buildPdf(d, regular: await loadFont!('assets/fonts/NotoSans-Regular.ttf'), bold: await loadFont('assets/fonts/NotoSans-Bold.ttf'));
      case ExportKind.xlsx:
        name = '$base.xlsx';
        bytes = buildXlsx(d);
      case ExportKind.csv:
        name = '${base}_csv.zip';
        bytes = _zip(buildCsv(d).map((k, v) => MapEntry(k, utf8.encode(v))));
      case ExportKind.shp:
        name = '${base}_shp.zip';
        bytes = _zip(buildShp(d));
      case ExportKind.fhmt:
        throw StateError('unreachable');
    }
  }
  Directory(dir).createSync(recursive: true);
  final f = File('$dir/$name')..writeAsBytesSync(bytes, flush: true);
  return f.path;
}
