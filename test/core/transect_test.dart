import 'package:fhm_tagger/core/geo.dart';
import 'package:fhm_tagger/core/transect.dart';
import 'package:flutter_test/flutter_test.dart';

/// Persegi [side] m dengan pojok barat daya di (-3.5, 122.1).
List<(double, double)> square(double side) {
  const sw = (-3.5, 122.1);
  final se = offsetPosition(sw.$1, sw.$2, side, 90);
  final nw = offsetPosition(sw.$1, sw.$2, side, 0);
  return [sw, se, (nw.$1, se.$2), nw];
}

void main() {
  test('square 128 m with a=b=32 gives 16 points 32 m apart', () {
    final poly = square(128);
    expect(polygonAreaM2(poly), closeTo(16384, 5));
    final p = transectPoints(poly, a: 32, b: 32, azimuthDeg: 0, startA: 16, startB: 16);
    expect(p.length, 16);
    // urut per transek: titik 1 dan 2 bertetangga sepanjang transek
    expect(distanceBetween(p[0], p[1]), closeTo(32, 0.1));
    for (final x in p) {
      expect(x.$1, inInclusiveRange(-3.5, poly[3].$1));
      expect(x.$2, inInclusiveRange(122.1, poly[1].$2));
    }
  });

  test('sampling intensity and spacing limits', () {
    expect(samplingIntensityPct(1, 168.334, 1024), closeTo(16.44, 0.01));
    expect(samplingIntensityPct(0, 168.334, 0), 0);
    final poly = square(128);
    expect(() => transectPoints(poly, a: 14, b: 32, azimuthDeg: 0, startA: 0, startB: 0, minSpacing: 15), throwsArgumentError);
    expect(() => transectPoints(square(1000), a: 15, b: 15, azimuthDeg: 0, startA: 0, startB: 0, minSpacing: 15), throwsArgumentError);
    expect(() => transectPoints(poly.sublist(0, 2), a: 32, b: 32, azimuthDeg: 0, startA: 0, startB: 0), throwsArgumentError);
  });
}
