import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fhm_tagger/report/pdf_writer.dart';
import 'package:fhm_tagger/report/report_data.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

ByteData font(String n) => ByteData.sublistView(File('assets/fonts/$n').readAsBytesSync());

void main() {
  late Fx fx;
  late ReportData d;
  setUp(() async {
    fx = await Fx.create();
    await fx.period('S1', [3, 4, 5], deadInPu1: true);
    d = await buildReport(fx.repo, await fx.period('S2', [6, 7, 8]));
  });
  tearDown(() => fx.db.close());

  test('pdf starts with %PDF and has pages', () async {
    final b = await buildPdf(d, regular: font('NotoSans-Regular.ttf'), bold: font('NotoSans-Bold.ttf'), compress: false);
    expect(latin1.decode(b.sublist(0, 4)), '%PDF');
    final s = latin1.decode(b);
    expect(RegExp(r'/Type\s*/Page\b').allMatches(s).length, greaterThanOrEqualTo(3));
  });

  test('pdf title names project and period', () async {
    final b = await buildPdf(d, regular: font('NotoSans-Regular.ttf'), bold: font('NotoSans-Bold.ttf'), compress: false);
    expect(latin1.decode(b), contains('Laporan FHM - Uji - S2'));
  });

  test('pdf text sanitizer', () {
    expect(pdfSafe('d = √(Σd²), H ≥ 1,3'), 'd = akar(Σd²), H >= 1,3');
  });
}
