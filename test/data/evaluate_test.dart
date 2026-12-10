import 'package:drift/drift.dart' show Value;
import 'package:fhm_tagger/core/damage.dart';
import 'package:fhm_tagger/core/diameter.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/evaluate.dart';
import 'package:fhm_tagger/data/settings.dart';
import 'package:flutter_test/flutter_test.dart';

final types = {for (final d in defaultDamageTypes) d.code: d};
final t0 = DateTime(2026, 12, 8, 9);

Measurement meas({
  String status = 'alive',
  String? deathCause,
  double? height = 7,
  double? crownBase = 2,
  String mode = 'diameter',
  double? luxOut = 50000,
  double? luxUnder = 15000,
  DateTime? luxOutAt,
  DateTime? luxUnderAt,
  double? dieback = 0,
  List<double?> radii = const [1.2, 1.0, 1.4, 0.8],
  bool doubtful = false,
}) =>
    Measurement(
      id: 'm', puId: 'pu', tagNo: '1', status: status, deathCause: deathCause, heightM: height, crownBaseM: crownBase,
      diameterMode: mode, luxOutside: luxOut, luxUnder: luxUnder, luxOutsideAt: luxOutAt ?? t0, luxUnderAt: luxUnderAt ?? t0,
      densioGrid25: false, dieback: dieback, rN: radii[0], rE: radii[1], rS: radii[2], rW: radii[3],
      doubtful: doubtful, observer: 'A', updatedAt: t0,
    );

Stem stem(double v, [int i = 0]) => Stem(id: 's$i', measurementId: 'm', idx: i, value: v);
DamagePointRow pt(int loc, String code, double sev, {int i = 0, String? note, String? photo}) =>
    DamagePointRow(id: 'd$i', measurementId: 'm', idx: i, location: loc, typeCode: code, severity: sev, note: note, photoPath: photo);

void main() {
  const s = ProjectSettings();

  test('complete live tree gives TreeResult', () {
    final e = evaluateMeasurement(meas(), [stem(15)], [pt(3, '03', 35)], types, s);
    expect(e.missing, isEmpty);
    expect(e.lbdsCm2, closeTo(176.7146, 1e-4));
    expect(e.point, MeasurePoint.dbh);
    expect(e.ik, closeTo(3.51, 1e-9));
    expect(e.crownClasses, [3, 3, 3, 3, 1]);
    expect(e.vcr, 2);
    expect(e.result!.lbdsM2, closeTo(0.0176715, 1e-7));
  });

  test('missing fields listed', () {
    final e = evaluateMeasurement(meas(height: null, dieback: null, radii: const [1, null, 1, 1]), [], [], types, s);
    expect(e.missing, containsAll(['heightM', 'stems', 'dieback', 'radii']));
    expect(e.result, isNull);
  });

  test('height change switches measure point', () {
    expect(evaluateMeasurement(meas(height: 1.2, crownBase: 0.3), [stem(3)], [], types, s).point, MeasurePoint.drc);
    final e = evaluateMeasurement(meas(height: 1.5, crownBase: 0.3), [stem(3)], [], types, s);
    expect(e.point, MeasurePoint.dbh);
    expect(e.diameterCm, 3);
  });

  test('circumference mode converts and stems combine', () {
    final e = evaluateMeasurement(meas(mode: 'circumference'), [stem(47.12)], [], types, s);
    expect(e.diameterCm, closeTo(14.9988, 1e-4));
    final m = evaluateMeasurement(meas(), [stem(10), stem(8, 1)], [], types, s);
    expect(m.diameterCm, closeTo(12.8062, 1e-4));
  });

  test('photo needed near threshold', () {
    final e = evaluateMeasurement(meas(), [stem(15)], [pt(3, '01', 22)], types, s);
    expect(e.warnings, contains('photoNeeded:0'));
    final ok = evaluateMeasurement(meas(), [stem(15)], [pt(3, '01', 22, photo: 'a.jpg')], types, s);
    expect(ok.warnings, isNot(contains('photoNeeded:0')));
  });

  test('below threshold, odd pair, note 31 warnings', () {
    final e = evaluateMeasurement(meas(), [stem(15)], [pt(3, '01', 10), pt(3, '24', 40, i: 1), pt(5, '31', 20, i: 2)], types, s);
    expect(e.warnings, containsAll(['belowThreshold:0', 'oddPair:1', 'noteRequired:2']));
    expect(e.blocking, isTrue);
  });

  test('lux under > outside becomes error', () {
    final e = evaluateMeasurement(meas(luxUnder: 60000), [stem(15)], [], types, s);
    expect(e.result, isNull);
    expect(e.warnings.any((w) => w.startsWith('error:')), isTrue);
  });

  test('lux gap warning', () {
    final e = evaluateMeasurement(meas(luxUnderAt: t0.add(const Duration(seconds: 90))), [stem(15)], [], types, s);
    expect(e.warnings, contains('luxGap'));
  });

  test('dead tree needs cause only', () {
    final e = evaluateMeasurement(meas(status: 'dead', height: null, dieback: null), [], [], types, s);
    expect(e.missing, ['deathCause']);
    final ok = evaluateMeasurement(meas(status: 'dead', deathCause: '600', height: null), [], [], types, s);
    expect(ok.result, isNotNull);
    expect(evaluateMeasurement(meas(status: 'dead', deathCause: '999'), [], [], types, s).warnings, contains('note999'));
  });

  test('densiometer method', () {
    const d = ProjectSettings(crownMethod: 'densiometer');
    final m = meas(luxOut: null, luxUnder: null);
    expect(evaluateMeasurement(m, [stem(15)], [], types, d).missing, ['densioSpots']);
  });

  test('measure point chosen per tree only in reklamasi', () {
    final m = meas().copyWith(measurePoint: const Value('drc'));
    expect(evaluateMeasurement(m, [stem(15)], [], types, s).point, MeasurePoint.drc);
    expect(evaluateMeasurement(m, [stem(15)], [], types, const ProjectSettings.fhm()).point, MeasurePoint.dbh);
  });
}
