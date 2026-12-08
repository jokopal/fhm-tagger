import 'package:excel/excel.dart';

import 'report_data.dart';
import 'tables.dart';

CellValue? _cell(Object? v) => switch (v) {
      null => null,
      int i => IntCellValue(i),
      double x => x.isFinite ? DoubleCellValue(x) : null,
      bool b => TextCellValue(b ? 'ya' : 'tidak'),
      _ => TextCellValue(v.toString()),
    };

/// XLSX enam sheet (PRD §8).
List<int> buildXlsx(ReportData d) {
  final x = Excel.createExcel();
  final first = x.getDefaultSheet()!;
  final tables = [tallysheet(d), puTable(d), classTable(d), plotTable(d), trendTable(d), metaTable(d)];
  for (final t in tables) {
    final sh = x[t.name];
    sh.appendRow([for (final h in t.header) TextCellValue(h)]);
    for (final r in t.rows) {
      sh.appendRow([for (final v in r) _cell(v)]);
    }
  }
  x.delete(first);
  return x.encode()!;
}
