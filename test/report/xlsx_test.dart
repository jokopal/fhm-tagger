import 'package:excel/excel.dart';
import 'package:fhm_tagger/report/report_data.dart';
import 'package:fhm_tagger/report/xlsx_writer.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

void main() {
  late Fx fx;
  setUp(() async => fx = await Fx.create());
  tearDown(() => fx.db.close());

  test('xlsx has six sheets and tallysheet header', () async {
    final d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5]));
    final x = Excel.decodeBytes(buildXlsx(d));
    expect(x.tables.keys.toSet(), {'Tallysheet', 'Rekap PU', 'Kelas skor', 'Skor plot', 'Tren', 'Metadata'});
    final h = x.tables['Tallysheet']!.rows.first.map((c) => c?.value.toString()).toList();
    expect(h.take(4), ['Plot', 'PU', 'No', 'Jenis']);
    expect(h, containsAll(['Diameter (cm)', 'Tinggi (m)', 'TBBC (m)', 'Intensitas bawah (lux)', 'Intensitas luar (lux)', 'U (m)', 'T (m)', 'S (m)', 'B (m)', 'Dieback (%)', 'Lokasi 1', 'Tipe 1', 'Keparahan 1', 'Bobot lokasi 1']));
  });

  test('tallysheet row values', () async {
    final d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5]));
    final sh = Excel.decodeBytes(buildXlsx(d)).tables['Tallysheet']!;
    final h = sh.rows.first.map((c) => c?.value.toString()).toList();
    final r = sh.rows[1];
    expect(r[h.indexOf('Plot')]!.value.toString(), 'Mawar');
    expect(r[h.indexOf('No')]!.value.toString(), '1');
    expect(double.parse(r[h.indexOf('Diameter (cm)')]!.value.toString()), 3);
    expect(r[h.indexOf('Tipe 1')]!.value.toString(), '03');
    final meta = Excel.decodeBytes(buildXlsx(d)).tables['Metadata']!;
    expect(meta.rows.map((row) => row.first?.value.toString()), contains('Versi aplikasi'));
  });
}
