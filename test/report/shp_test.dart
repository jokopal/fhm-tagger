import 'dart:typed_data';

import 'package:fhm_tagger/report/report_data.dart';
import 'package:fhm_tagger/report/shp_writer.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

ByteData bd(List<int> b) => ByteData.sublistView(Uint8List.fromList(b));

void main() {
  late Fx fx;
  late ReportData d;
  setUp(() async {
    fx = await Fx.create();
    d = await buildReport(fx.repo, await fx.period('S1', [3, 4, 5]));
  });
  tearDown(() => fx.db.close());

  test('shp header and record bytes', () {
    final f = buildShp(d);
    expect(f.keys.toSet(), containsAll(['pu.shp', 'pu.shx', 'pu.dbf', 'pu.prj', 'pu.cpg', 'pohon.shp', 'pohon.shx', 'pohon.dbf', 'pohon.prj', 'pohon.cpg']));
    final shp = bd(f['pu.shp']!);
    expect(shp.getInt32(0, Endian.big), 9994);
    expect(shp.getInt32(24, Endian.big) * 2, f['pu.shp']!.length);
    expect(shp.getInt32(28, Endian.little), 1000);
    expect(shp.getInt32(32, Endian.little), 1);
    expect(shp.getFloat64(36, Endian.little), 122.1); // xmin = bujur
    expect(shp.getFloat64(44, Endian.little), -3.5); // ymin = lintang
    expect(shp.getInt32(100, Endian.big), 1); // nomor record
    expect(shp.getInt32(104, Endian.big), 10); // panjang isi (word)
    expect(shp.getInt32(108, Endian.little), 1);
    expect(shp.getFloat64(112, Endian.little), 122.1);
    expect(shp.getFloat64(120, Endian.little), -3.5);
    final shx = bd(f['pu.shx']!);
    expect(shx.getInt32(24, Endian.big) * 2, f['pu.shx']!.length);
    expect(shx.getInt32(100, Endian.big), 50);
    expect(String.fromCharCodes(f['pu.prj']!), startsWith('GEOGCS["GCS_WGS_1984"'));
  });

  test('dbf header field descriptors and record', () {
    final dbf = buildShp(d)['pu.dbf']!;
    final b = bd(dbf);
    expect(dbf[0], 3);
    expect(b.getUint32(4, Endian.little), 1);
    final headerLen = b.getUint16(8, Endian.little), recLen = b.getUint16(10, Endian.little);
    expect(dbf[headerLen - 1], 0x0D);
    expect(String.fromCharCodes(dbf.sublist(32, 36)), 'PLOT');
    expect(String.fromCharCode(dbf[32 + 11]), 'C');
    expect(dbf.length, headerLen + recLen + 1);
    expect(dbf.last, 0x1A);
    expect(String.fromCharCodes(dbf.sublist(headerLen + 1, headerLen + 6)), 'Mawar');
  });

  test('pu without gps skipped in shp', () {
    final f = buildShp(d);
    expect((f['pu.shp']!.length - 100) ~/ 28, 1);
    expect((f['pohon.shp']!.length - 100) ~/ 28, 1);
  });
}
