import 'package:fhm_tagger/core/damage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t = {for (final d in defaultDamageTypes) d.code: d};

  test('tabel bawaan 17 tipe, 07 liana berkayu bobot 1.0', () {
    expect(defaultDamageTypes.length, 17);
    expect(t['07']!.weight, 1.0);
    expect(t['07']!.threshold, 20);
    expect(t['05']!.threshold, isNull);
    expect(t['31']!.requiresNote, isTrue);
  });
  test('bobot lokasi', () {
    expect([0, 1, 2, 3, 4, 5, 6, 7, 8, 9].map(locationWeight), [0, 2.0, 2.0, 1.8, 1.8, 1.6, 1.2, 1.0, 1.0, 1.0]);
    expect(() => locationWeight(10), throwsArgumentError);
  });
  test('T13', () => expect(evaluatePoint(const DamagePoint(location: 3, typeCode: '03', severity: 35), t).ik, closeTo(3.51, 1e-9)));
  test('T14 IK pohon = maks', () => expect(treeIk(const [DamagePoint(location: 3, typeCode: '03', severity: 35), DamagePoint(location: 9, typeCode: '24', severity: 40)], t), closeTo(3.51, 1e-9)));
  test('T15 di bawah ambang', () {
    final r = evaluatePoint(const DamagePoint(location: 3, typeCode: '01', severity: 15), t);
    expect(r.ik, 0);
    expect(r.belowThreshold, isTrue);
  });
  test('T16 tanpa ambang', () => expect(evaluatePoint(const DamagePoint(location: 3, typeCode: '05', severity: 5), t).ik, closeTo(1.8 * 2.0 * 1.0, 1e-9)));
  test('T17 + tabel keparahan', () {
    expect(severityWeight(0.5), 0);
    expect(severityWeight(9.5), 1.0);
    expect(severityWeight(10), 1.1);
    expect(severityWeight(95), 1.9);
    expect(severityWeight(100), 1.9);
    expect(() => severityWeight(101), throwsArgumentError);
  });
  test('lokasi 0 = tidak rusak', () => expect(treeIk(const [DamagePoint(location: 0, typeCode: '31', severity: 0)], t), 0));
  test('all points below threshold gives zero', () => expect(treeIk(const [DamagePoint(location: 3, typeCode: '01', severity: 10), DamagePoint(location: 9, typeCode: '24', severity: 20)], t), 0));
  test('maks 3 titik, kode tak dikenal ditolak', () {
    const p = DamagePoint(location: 3, typeCode: '03', severity: 35);
    expect(() => treeIk(const [p, p, p, p], t), throwsArgumentError);
    expect(() => evaluatePoint(const DamagePoint(location: 3, typeCode: '99', severity: 35), t), throwsArgumentError);
    expect(treeIk(const [], t), 0);
  });
  test('pasangan janggal', () {
    expect(isOddPair(3, '24'), isTrue);
    expect(isOddPair(9, '24'), isFalse);
    expect(isOddPair(8, '03'), isTrue);
    expect(isOddPair(3, '03'), isFalse);
  });
}
