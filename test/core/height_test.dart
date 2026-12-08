import 'package:fhm_tagger/core/height.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('T4 persen', () => expect(treeHeight(distanceM: 10, top: 60, bottom: 10, bottomIsDepression: true, unit: AngleUnit.percent), closeTo(7.0, 1e-9)));
  test('T5 derajat', () => expect(treeHeight(distanceM: 10, top: 30, bottom: 5, bottomIsDepression: true, unit: AngleUnit.degree), closeTo(6.6484, 1e-4)));
  test('elevasi dikurangi', () => expect(treeHeight(distanceM: 10, top: 60, bottom: 10, bottomIsDepression: false, unit: AngleUnit.percent), closeTo(5.0, 1e-9)));
  test('T6 koreksi lereng', () => expect(horizontalDistance(10.5, 15), closeTo(10.1422, 1e-4)));
  test('tanOf', () {
    expect(tanOf(60, AngleUnit.percent), closeTo(0.6, 1e-12));
    expect(tanOf(45, AngleUnit.degree), closeTo(1.0, 1e-12));
  });
  test('rejects impossible inputs', () {
    expect(() => treeHeight(distanceM: 10, top: 10, bottom: 20, bottomIsDepression: false, unit: AngleUnit.percent), throwsArgumentError);
    expect(() => treeHeight(distanceM: 0, top: 10, bottom: 0, bottomIsDepression: true, unit: AngleUnit.percent), throwsArgumentError);
  });
}
