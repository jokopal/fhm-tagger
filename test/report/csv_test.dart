import 'package:fhm_tagger/report/csv_writer.dart';
import 'package:fhm_tagger/report/report_data.dart';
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
}
