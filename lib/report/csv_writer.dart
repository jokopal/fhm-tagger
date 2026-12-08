import 'report_data.dart';
import 'tables.dart';

String _field(Object? v) {
  final s = switch (v) {
    null => '',
    bool b => b ? 'ya' : 'tidak',
    double x when x.isFinite && x == x.roundToDouble() => x.toStringAsFixed(0),
    double x when !x.isFinite => '',
    // Teks yang diawali = + - @ dianggap rumus oleh Excel/LibreOffice: diberi awalan ' (CSV injection).
    String t when t.isNotEmpty && '=+-@\t\r'.contains(t[0]) => "'$t",
    _ => v.toString(),
  };
  return (s.contains(',') || s.contains('"') || s.contains('\n') || s.contains('\r')) ? '"${s.replaceAll('"', '""')}"' : s;
}

/// Satu baris CSV (RFC 4180), desimal titik.
String csvLine(List<Object?> values) => values.map(_field).join(',');

String _csv(ReportTable t) =>
    '﻿${[csvLine(t.header), for (final r in t.rows) csvLine(r)].join('\r\n')}\r\n';

/// CSV satu file per tabel (PRD §8), UTF-8 dengan BOM.
Map<String, String> buildCsv(ReportData d) => {
      'pohon.csv': _csv(tallysheet(d)),
      'titik_kerusakan.csv': _csv(damagePoints(d)),
      'pu.csv': _csv(puTable(d)),
      'plot.csv': _csv(plotTable(d)),
      'tren.csv': _csv(trendTable(d)),
      'metadata.csv': _csv(metaTable(d)),
    };
