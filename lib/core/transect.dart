import 'dart:math';

import 'geo.dart';

const _rad = pi / 180;

/// Batas jumlah titik rencana per blok.
const maxTransectPoints = 2000;

/// Proyeksi datar lokal (meter, x timur, y utara) di sekitar titik pertama — cukup untuk luas blok reklamasi.
(double, double) _toXY((double, double) o, (double, double) p) =>
    ((p.$2 - o.$2) * _rad * earthR * cos(o.$1 * _rad), (p.$1 - o.$1) * _rad * earthR);

(double, double) _toLatLon((double, double) o, (double, double) xy) =>
    (o.$1 + xy.$2 / earthR / _rad, o.$2 + xy.$1 / (earthR * cos(o.$1 * _rad)) / _rad);

/// Luas poligon (m²), rumus tali sepatu.
double polygonAreaM2(List<(double, double)> polygon) {
  if (polygon.length < 3) return 0;
  final xy = [for (final p in polygon) _toXY(polygon.first, p)];
  var s = 0.0;
  for (var i = 0; i < xy.length; i++) {
    final a = xy[i], b = xy[(i + 1) % xy.length];
    s += a.$1 * b.$2 - b.$1 * a.$2;
  }
  return s.abs() / 2;
}

bool _inside(List<(double, double)> poly, double x, double y) {
  var inside = false;
  for (var i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    final a = poly[i], b = poly[j];
    if ((a.$2 > y) != (b.$2 > y) && x < (b.$1 - a.$1) * (y - a.$2) / (b.$2 - a.$2) + a.$1) inside = !inside;
  }
  return inside;
}

/// Titik pusat plot pada transek sejajar berazimut [azimuthDeg]: jarak antar-transek [a], antarplot [b].
/// [startA] ∈ [0,a) dan [startB] ∈ [0,b) = awal acak (systematic sampling with random start).
/// Urutan: per transek, sepanjang azimut.
List<(double, double)> transectPoints(
  List<(double, double)> polygon, {
  required double a,
  required double b,
  required double azimuthDeg,
  required double startA,
  required double startB,
  double minSpacing = 0,
}) {
  if (polygon.length < 3) throw ArgumentError('Batas blok butuh minimal 3 titik');
  if (a <= 0 || b <= 0 || a < minSpacing || b < minSpacing) {
    throw ArgumentError('Jarak a dan b minimal ${minSpacing.ceil()} m');
  }
  final o = polygon.first;
  final th = azimuthDeg * _rad;
  // u = tegak lurus transek, v = sepanjang transek.
  (double, double) toUV((double, double) xy) => (xy.$1 * cos(th) - xy.$2 * sin(th), xy.$1 * sin(th) + xy.$2 * cos(th));
  (double, double) toXY((double, double) uv) => (uv.$1 * cos(th) + uv.$2 * sin(th), -uv.$1 * sin(th) + uv.$2 * cos(th));

  final uv = [for (final p in polygon) toUV(_toXY(o, p))];
  final us = uv.map((p) => p.$1), vs = uv.map((p) => p.$2);
  final uMin = us.reduce(min), uMax = us.reduce(max), vMin = vs.reduce(min), vMax = vs.reduce(max);
  if (((uMax - uMin) / a + 1) * ((vMax - vMin) / b + 1) > maxTransectPoints * 2) {
    throw ArgumentError('Terlalu banyak titik: perbesar a atau b');
  }
  final out = <(double, double)>[];
  for (var u = uMin + startA; u <= uMax; u += a) {
    for (var v = vMin + startB; v <= vMax; v += b) {
      if (_inside(uv, u, v)) out.add(_toLatLon(o, toXY((u, v))));
    }
  }
  if (out.length > maxTransectPoints) throw ArgumentError('Terlalu banyak titik: perbesar a atau b');
  return out;
}

/// Intensitas sampling (%) = jumlah plot × luas plot ÷ luas blok.
double samplingIntensityPct(int plots, double unitAreaM2, double blockAreaM2) =>
    blockAreaM2 <= 0 ? 0 : plots * unitAreaM2 / blockAreaM2 * 100;
