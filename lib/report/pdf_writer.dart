import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'codes.dart';
import 'report_data.dart';
import 'tables.dart';

/// Ganti glyph yang tidak ada di font laporan.
String pdfSafe(String s) => s.replaceAll('√', 'akar').replaceAll('≥', '>=').replaceAll('≤', '<=').replaceAll('→', '->');

String _fmt(Object? v) => switch (v) {
      null => '',
      bool b => b ? 'ya' : 'tidak',
      double x when !x.isFinite => '',
      double x when x == x.roundToDouble() && x.abs() < 1e6 => x.toStringAsFixed(0),
      // Nilai sudah dibulatkan di tables.dart (PRD §6.5); tampilkan s.d. 4 desimal tanpa nol di belakang.
      double x => x.toStringAsFixed(4).replaceFirst(RegExp(r'0+$'), '').replaceAll('.', ','),
      _ => pdfSafe(v.toString()),
    };

pw.Widget _table(List<String> header, List<List<Object?>> rows, {double fontSize = 7}) => pw.TableHelper.fromTextArray(
      headers: header.map(pdfSafe).toList(),
      data: [for (final r in rows) r.map(_fmt).toList()],
      headerStyle: pw.TextStyle(fontSize: fontSize, fontWeight: pw.FontWeight.bold),
      cellStyle: pw.TextStyle(fontSize: fontSize),
      headerDecoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFFDCE8D8)),
      cellAlignment: pw.Alignment.centerLeft,
    );

pw.Widget _pick(ReportTable t, List<String> cols) {
  final idx = [for (final c in cols) t.header.indexOf(c)];
  return _table(cols, [for (final r in t.rows) [for (final i in idx) r[i]]]);
}

/// Laporan PDF A4 lanskap (PRD §8).
Future<List<int>> buildPdf(ReportData d, {required ByteData regular, required ByteData bold, bool compress = true}) async {
  final title = 'Laporan FHM - ${d.projectName} - ${d.periodName}';
  final doc = pw.Document(compress: compress, title: title, author: d.meta.observer, creator: 'FHM Tagger ${d.meta.appVersion}');
  final theme = pw.ThemeData.withFont(base: pw.Font.ttf(regular), bold: pw.Font.ttf(bold));
  pw.Widget h(String s) => pw.Padding(padding: const pw.EdgeInsets.only(top: 10, bottom: 6), child: pw.Text(pdfSafe(s), style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)));
  pw.MultiPage page(PdfPageFormat f, List<pw.Widget> body) => pw.MultiPage(
        pageFormat: f,
        theme: theme,
        margin: const pw.EdgeInsets.all(28),
        footer: (c) => pw.Align(
            alignment: pw.Alignment.centerRight,
            child: pw.Text('${pdfSafe(title)} · hal. ${c.pageNumber}/${c.pagesCount}', style: const pw.TextStyle(fontSize: 7))),
        build: (_) => body,
      );

  // 1. Ringkasan plot
  doc.addPage(page(PdfPageFormat.a4.landscape, [
    pw.Text(pdfSafe(title), style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
    pw.Text('Dibuat ${d.meta.generatedAt.toIso8601String().substring(0, 16)} oleh ${pdfSafe(d.meta.observer)}', style: const pw.TextStyle(fontSize: 9)),
    h('1. Ringkasan plot'),
    for (final p in d.plots) ...[
      pw.Text('Plot ${pdfSafe(p.code)} (${p.isFinal ? 'FINAL' : 'SEMENTARA'})', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
      pw.Bullet(text: 'Skor total relatif: ${_fmt(r2(p.rel.plotTotal))} - kelas ${healthName(p.rel.plotClass)}'),
      if (p.abs != null) pw.Bullet(text: 'Skor total absolut (baseline): ${_fmt(r2(p.abs!.plotTotal))} - kelas ${healthName(p.abs!.plotClass)}'),
      pw.Bullet(text: 'Skor indikator: produktivitas ${_fmt(r2(p.rel.plotProd))}, kerusakan ${_fmt(r2(p.rel.plotIk))}, tajuk ${_fmt(r2(p.rel.plotVcr))}'),
      if (p.rel.plotWeakest.isNotEmpty)
        pw.Bullet(text: 'Indikator terlemah: ${p.rel.plotWeakest.map(indicatorName).join(', ')}. '
            'Tindak lanjut: prioritaskan pemeriksaan lapangan pada indikator ini.'),
      pw.SizedBox(height: 6),
    ],
    h('2. Rekap PU'),
    _pick(puTable(d), ['Plot', 'PU', 'Jumlah pohon', 'Mati/hilang', 'Mortalitas (%)', 'LBDS DBH (m²/ha)', 'LBDS DRC (m²/ha)', 'IK', 'VCR',
      'Skor produktivitas', 'Skor kerusakan', 'Skor tajuk', 'Total', 'Kelas', 'Indikator terlemah', 'Total absolut']),
  ]));

  // 3–4. Kelas skor, mortalitas
  final ct = classTable(d);
  doc.addPage(page(PdfPageFormat.a4.landscape, [
    h('3. Tabel 10 kelas per indikator'),
    _table(ct.header, ct.rows),
    h('4. Mortalitas & penyebab kematian'),
    _table(['Plot', 'PU', 'Jumlah pohon', 'Mati/hilang', 'Mortalitas (%)', 'Penyebab'], [
      for (final p in d.pus)
        [p.plot, p.pu, p.nTotal, p.nDead, p.mortalityPct,
          p.deathCauses.entries.map((e) => '${e.key} ${deathCauseNames[e.key] ?? ''} (${e.value})').join('; ')],
    ]),
  ]));

  // 5–6. Tren, metadata
  final tt = trendTable(d), mt = metaTable(d);
  doc.addPage(page(PdfPageFormat.a4.landscape, [
    h('5. Tren antarperiode'),
    _table(tt.header, tt.rows),
    h('6. Metadata metode'),
    _table(mt.header, mt.rows),
  ]));
  return doc.save();
}
