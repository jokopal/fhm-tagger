import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'report_data.dart';
import 'tables.dart';

const wgs84Prj = 'GEOGCS["GCS_WGS_1984",DATUM["D_WGS_1984",SPHEROID["WGS_1984",6378137.0,298.257223563]],'
    'PRIMEM["Greenwich",0.0],UNIT["Degree",0.0174532925199433]]';

/// Kolom DBF: nama ≤ 10 huruf, tipe C/N.
class DbfField {
  final String name;
  final String type;
  final int length, decimals;
  const DbfField.c(this.name, this.length) : type = 'C', decimals = 0;
  const DbfField.n(this.name, this.length, this.decimals) : type = 'N';
}

class _Feature {
  final double x, y;
  final List<Object?> values;
  const _Feature(this.x, this.y, this.values);
}

Uint8List _header(int fileLenBytes, List<_Feature> fs) {
  final b = ByteData(100);
  b.setInt32(0, 9994, Endian.big);
  b.setInt32(24, fileLenBytes ~/ 2, Endian.big);
  b.setInt32(28, 1000, Endian.little);
  b.setInt32(32, 1, Endian.little);
  if (fs.isNotEmpty) {
    b.setFloat64(36, fs.map((f) => f.x).reduce(min), Endian.little);
    b.setFloat64(44, fs.map((f) => f.y).reduce(min), Endian.little);
    b.setFloat64(52, fs.map((f) => f.x).reduce(max), Endian.little);
    b.setFloat64(60, fs.map((f) => f.y).reduce(max), Endian.little);
  }
  return b.buffer.asUint8List();
}

(Uint8List, Uint8List) _shpShx(List<_Feature> fs) {
  final shp = BytesBuilder()..add(_header(100 + 28 * fs.length, fs));
  final shx = BytesBuilder()..add(_header(100 + 8 * fs.length, fs));
  for (final (i, f) in fs.indexed) {
    final r = ByteData(28)
      ..setInt32(0, i + 1, Endian.big)
      ..setInt32(4, 10, Endian.big)
      ..setInt32(8, 1, Endian.little)
      ..setFloat64(12, f.x, Endian.little)
      ..setFloat64(20, f.y, Endian.little);
    shp.add(r.buffer.asUint8List());
    final x = ByteData(8)
      ..setInt32(0, (100 + 28 * i) ~/ 2, Endian.big)
      ..setInt32(4, 10, Endian.big);
    shx.add(x.buffer.asUint8List());
  }
  return (shp.toBytes(), shx.toBytes());
}

List<int> _fit(List<int> bytes, int len, {required bool right}) {
  if (bytes.length > len) return bytes.sublist(0, len);
  final pad = List<int>.filled(len - bytes.length, 0x20);
  return right ? [...pad, ...bytes] : [...bytes, ...pad];
}

/// Potong UTF-8 tanpa memotong di tengah karakter.
List<int> _utf8Cut(String s, int len) {
  var b = utf8.encode(s);
  while (b.length > len) {
    s = s.substring(0, s.length - 1);
    b = utf8.encode(s);
  }
  return b;
}

Uint8List buildDbf(List<DbfField> fields, List<List<Object?>> rows, {DateTime? date}) {
  final now = date ?? DateTime.now();
  final headerLen = 32 + 32 * fields.length + 1;
  final recLen = 1 + fields.fold<int>(0, (s, f) => s + f.length);
  final h = ByteData(32)
    ..setUint8(0, 3)
    ..setUint8(1, now.year - 1900)
    ..setUint8(2, now.month)
    ..setUint8(3, now.day)
    ..setUint32(4, rows.length, Endian.little)
    ..setUint16(8, headerLen, Endian.little)
    ..setUint16(10, recLen, Endian.little);
  final out = BytesBuilder()..add(h.buffer.asUint8List());
  for (final f in fields) {
    final d = Uint8List(32);
    d.setAll(0, ascii.encode(f.name.substring(0, min(10, f.name.length))));
    d[11] = f.type.codeUnitAt(0);
    d[16] = f.length;
    d[17] = f.decimals;
    out.add(d);
  }
  out.addByte(0x0D);
  for (final r in rows) {
    out.addByte(0x20);
    for (final (i, f) in fields.indexed) {
      final v = r[i];
      if (f.type == 'N') {
        final s = switch (v) {
          null => '',
          num n when n.isFinite => n.toStringAsFixed(f.decimals),
          _ => '',
        };
        out.add(_fit(ascii.encode(s.length > f.length ? '' : s), f.length, right: true));
      } else {
        final s = switch (v) { null => '', bool b => b ? 'ya' : 'tidak', _ => v.toString() };
        out.add(_fit(_utf8Cut(s, f.length), f.length, right: false));
      }
    }
  }
  out.addByte(0x1A);
  return out.toBytes();
}

Map<String, List<int>> _layer(String name, List<DbfField> fields, List<_Feature> fs) {
  final (shp, shx) = _shpShx(fs);
  return {
    '$name.shp': shp,
    '$name.shx': shx,
    '$name.dbf': buildDbf(fields, fs.map((f) => f.values).toList()),
    '$name.prj': ascii.encode(wgs84Prj),
    '$name.cpg': ascii.encode('UTF-8'),
  };
}

const puFields = [
  DbfField.c('PLOT', 20), DbfField.c('PU', 20), DbfField.c('PENGAMAT', 40), DbfField.n('AKURASI', 8, 1), DbfField.n('LERENG', 6, 1),
  DbfField.n('N_POHON', 5, 0), DbfField.n('N_MATI', 5, 0), DbfField.n('MORTAL', 6, 2), DbfField.n('LBDS_DBH', 10, 4),
  DbfField.n('LBDS_DRC', 10, 4), DbfField.n('IK', 8, 2), DbfField.n('VCR', 6, 2), DbfField.n('S_PROD', 6, 2), DbfField.n('S_IK', 4, 0),
  DbfField.n('S_VCR', 4, 0), DbfField.n('TOTAL', 6, 2), DbfField.c('KELAS', 15), DbfField.c('LEMAH', 40), DbfField.n('TOTAL_ABS', 6, 2),
];

const treeFields = [
  DbfField.c('PLOT', 20), DbfField.c('PU', 20), DbfField.c('TAG', 10), DbfField.c('JENIS', 40), DbfField.c('STATUS', 10),
  DbfField.c('MATI', 5), DbfField.n('DIAM', 8, 2), DbfField.c('TITIK', 3), DbfField.n('LBDS', 10, 2), DbfField.n('TINGGI', 7, 2),
  DbfField.n('TBBC', 7, 2), DbfField.n('IK', 8, 2), DbfField.n('VCR', 3, 0), DbfField.c('LENGKAP', 5), DbfField.c('POS_PU', 5),
];

/// `pu.*` dan `pohon.*`, WGS84. Titik tanpa koordinat dilewati.
Map<String, List<int>> buildShp(ReportData d) {
  final pus = [
    for (final p in d.pus)
      if (p.lat != null && p.lon != null)
        _Feature(p.lon!, p.lat!, [
          p.plot, p.pu, p.observer, p.accuracyM, p.slopeDeg, p.nTotal, p.nDead, p.mortalityPct, p.summary.lbdsDbh,
          p.summary.lbdsDrc, p.summary.ik, p.summary.vcr, p.rel.sProd, p.rel.sIk, p.rel.sVcr, p.rel.total, healthName(p.rel.cls),
          p.rel.weakest.map(indicatorName).join(', '), p.abs?.total,
        ]),
  ];
  final trees = [
    for (final t in d.trees)
      if (t.treeLat != null && t.treeLon != null)
        _Feature(t.treeLon!, t.treeLat!, [
          t.plot, t.pu, t.tag, t.species, statusName[t.status] ?? t.status, t.deathCause, t.diameterCm, t.point, t.lbdsCm2,
          t.heightM, t.crownBaseM, t.ik, t.vcr, t.complete, t.distanceM == null || t.azimuthDeg == null,
        ]),
  ];
  return {..._layer('pu', puFields, pus), ..._layer('pohon', treeFields, trees)};
}
