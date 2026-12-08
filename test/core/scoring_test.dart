import 'package:fhm_tagger/core/scoring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('T18 naik', () {
    final c = ClassTable.fromValues([0.001, 0.002, 0.003], ascending: true);
    expect([c.score(0.001), c.score(0.002), c.score(0.003)], [1, 6, 10]);
  });
  test('boundary value gets higher score despite float error', () {
    final c = ClassTable.fromValues([0.1, 0.7], ascending: true); // w = 0.06
    expect(c.score(0.1 + 0.06 * 3), 4);
  });
  test('T19 turun', () {
    final c = ClassTable.fromValues([0, 1, 2], ascending: false);
    expect([c.score(0), c.score(1), c.score(2)], [10, 6, 1]);
  });
  test('T20 lebar 0', () => expect(ClassTable.fromValues([5, 5], ascending: true).score(5), 10));
  test('clamp di luar rentang', () {
    final c = ClassTable.fromValues([1, 2], ascending: true);
    expect(c.score(0), 1);
    expect(c.score(9), 10);
  });
  test('nilai kosong ditolak', () => expect(() => ClassTable.fromValues([], ascending: true), throwsArgumentError));
  test('T21', () => expect(productivityScore(nDrc: 6, sDrc: 8, nDbh: 4, sDbh: 5), closeTo(6.8, 1e-9)));
  test('produktivitas satu kelompok & tanpa kelompok', () {
    expect(productivityScore(nDrc: 3, sDrc: 7), 7);
    expect(() => productivityScore(), throwsArgumentError);
  });
  test('T22', () {
    expect(healthClass(18.5), HealthClass.tinggi);
    expect(healthClass(18.4), HealthClass.sedang);
    expect(healthClass(3), HealthClass.sangatRendah);
    expect(healthClass(6.4), HealthClass.sangatRendah);
    expect(healthClass(25), HealthClass.sangatTinggi);
  });
  test('label & terlemah', () {
    expect(indicatorLabel(7), 'Sehat');
    expect(indicatorLabel(10), 'Sangat sehat');
    expect(indicatorLabel(1), 'Sangat sakit');
    expect(weakest({Indicator.productivity: 4, Indicator.damage: 4, Indicator.crown: 9}), [Indicator.productivity, Indicator.damage]);
  });
  test('tolerance actually exercised at boundary', () {
    // steps = 0.9999999999999998 → tanpa toleransi skor 1
    expect(ClassTable.fromValues([0.1, 0.4], ascending: true).score(0.13), 2);
  });
  test('values equal up to float error score 10', () {
    final c = ClassTable.fromValues([3.6, 3.5999999999999996], ascending: false);
    expect([c.score(3.6), c.score(3.5999999999999996)], [10, 10]);
  });
  test('frozen zero-width baseline still shows decline', () {
    final ik = ClassTable.fromValues([0, 0], ascending: false);
    expect(ik.score(0), 10);
    expect(ik.score(5), 1);
    final vcr = ClassTable.fromValues([4, 4], ascending: true);
    expect(vcr.score(4), 10);
    expect(vcr.score(1), 1);
  });
}
