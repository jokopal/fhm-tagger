import 'package:fhm_tagger/report/csv_writer.dart';
import 'package:fhm_tagger/report/report_data.dart';
import 'package:fhm_tagger/report/tables.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

void main() {
  test('csv escapes comma quote newline', () {
    expect(csvLine(['a,b', 'say "hi"', 'x\ny', 1.5, null, true]), '"a,b","say ""hi""","x\ny",1.5,,ya');
  });

  test('csv files and headers', () async {
    final fx = await Fx.create();
    final d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5]));
    final files = buildCsv(d);
    expect(files.keys.toSet(), {'pohon.csv', 'titik_kerusakan.csv', 'pu.csv', 'plot.csv', 'tren.csv', 'metadata.csv'});
    expect(files['pohon.csv']!.startsWith('﻿Plot,PU,No,Jenis'), isTrue);
    expect(files['pohon.csv']!.trim().split('\r\n').length, 4);
    expect(files['titik_kerusakan.csv']!, contains('Mawar,1,1,1,3,03,35'));
    await fx.db.close();
  });

  test('report decimals follow PRD 6.5', () async {
    final fx = await Fx.create();
    final d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5], finish: true));
    final t = puTable(d);
    final row = t.rows.first;
    expect(row[t.header.indexOf('LBDS DRC (m²/ha)')], 0.042);
    for (final r in [...t.rows, ...plotTable(d).rows, ...classTable(d).rows]) {
      for (final v in r.whereType<double>()) {
        expect((v * 1e4 - (v * 1e4).roundToDouble()).abs() < 1e-6 || v.abs() > 90, isTrue, reason: '$v');
      }
    }
    await fx.db.close();
  });
}
