import 'package:fhm_tagger/core/diameter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('T1 LBDS d=15', () {
    expect(lbdsCm2(15), closeTo(176.7146, 1e-4));
    expect(cm2ToM2(lbdsCm2(15)), closeTo(0.0176715, 1e-7));
  });
  test('T2 keliling', () => expect(diameterFromCircumference(47.12), closeTo(14.9988, 1e-4)));
  test('T3 multibatang', () => expect(combinedDiameter([10, 8]), closeTo(12.8062, 1e-4)));
  test('T7 titik ukur', () {
    expect(measurePointForHeight(1.2), MeasurePoint.drc);
    expect(measurePointForHeight(1.3), MeasurePoint.dbh);
  });
  test('rejects impossible inputs', () {
    expect(() => lbdsCm2(-1), throwsArgumentError);
    expect(() => combinedDiameter([]), throwsArgumentError);
    expect(() => measurePointForHeight(0), throwsArgumentError);
  });
}
