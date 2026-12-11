import 'package:fhm_tagger/core/geo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fhm subplot centers at 36.6 m, azimuth 360/120/240', () {
    final c = subplotCenters(-3.5, 122.1);
    expect(c.length, 4);
    expect(c[0], (-3.5, 122.1));
    expect(c[1].$1, closeTo(-3.499671, 1e-6));
    expect(c[1].$2, closeTo(122.1, 1e-9));
    for (var i = 1; i < 4; i++) {
      expect(distanceBetween(c[0], c[i]), closeTo(36.6, 0.01));
    }
    expect(c[2].$1, lessThan(-3.5));
    expect(c[2].$2, greaterThan(122.1)); // 120°: tenggara
    expect(c[3].$2, lessThan(122.1)); // 240°: barat daya
  });
}
