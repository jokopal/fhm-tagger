import 'package:fhm_tagger/core/crown.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('T8', () {
    expect(liveCrownRatio(7, 2), closeTo(71.4286, 1e-4));
    expect(crownClass(CrownParam.liveCrownRatio, 71.43), 3);
  });
  test('T9', () {
    final c = fromLux(50000, 15000);
    expect(c.transparency, closeTo(30, 1e-9));
    expect(c.density, closeTo(70, 1e-9));
  });
  test('T10 batas', () {
    expect(crownClass(CrownParam.liveCrownRatio, 40), 3);
    expect(crownClass(CrownParam.liveCrownRatio, 39.99), 2);
    expect(crownClass(CrownParam.liveCrownRatio, 20), 2);
    expect(crownClass(CrownParam.liveCrownRatio, 19.99), 1);
    expect(crownClass(CrownParam.density, 55), 3);
    expect(crownClass(CrownParam.density, 25), 2);
    expect(crownClass(CrownParam.density, 24.9), 1);
    expect(crownClass(CrownParam.transparency, 45), 3);
    expect(crownClass(CrownParam.transparency, 70), 2);
    expect(crownClass(CrownParam.transparency, 70.01), 1);
    expect(crownClass(CrownParam.dieback, 5), 3);
    expect(crownClass(CrownParam.dieback, 25), 2);
    expect(crownClass(CrownParam.dieback, 30), 1);
    expect(crownClass(CrownParam.diameter, 10.1), 3);
    expect(crownClass(CrownParam.diameter, 2.5), 2);
    expect(crownClass(CrownParam.diameter, 2.49), 1);
  });
  test('T11', () {
    expect(crownDiameter([1.2, 1.0, 1.4, 0.8]), closeTo(2.2, 1e-9));
    expect(crownClass(CrownParam.diameter, 2.2), 1);
  });
  test('T12 VCR', () {
    expect(vcr([3, 3, 3, 3, 1]), 2);
    expect(vcr([3, 2, 3, 3, 3]), 4);
    expect(vcr([3, 3, 3, 3, 3]), 4);
    expect(vcr([2, 2, 3, 3, 3]), 3);
    expect(vcr([2, 2, 2, 2, 2]), 3);
    expect(vcr([1, 1, 1, 1, 1]), 1);
  });
  test('densiometer', () {
    expect(fromDensiometer(40).transparency, closeTo(41.6, 1e-9));
    expect(fromDensiometer(40).density, closeTo(58.4, 1e-9));
    expect(fromDensiometer(41, grid25: true).transparency, closeTo(41, 1e-9));
  });
  test('jeda lux', () {
    expect(luxGapTooLong(DateTime(2026, 1, 1, 8), DateTime(2026, 1, 1, 8, 1, 1)), isTrue);
    expect(luxGapTooLong(DateTime(2026, 1, 1, 8, 1), DateTime(2026, 1, 1, 8)), isFalse);
  });
  test('rejects impossible inputs', () {
    expect(() => fromLux(100, 150), throwsArgumentError);
    expect(() => fromLux(0, 0), throwsArgumentError);
    expect(() => liveCrownRatio(5, 6), throwsArgumentError);
    expect(() => crownDiameter([1, 2, 3]), throwsArgumentError);
    expect(() => vcr([3, 3, 3, 3]), throwsArgumentError);
    expect(() => fromDensiometer(100), throwsArgumentError);
  });
}
