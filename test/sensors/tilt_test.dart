import 'package:fhm_tagger/sensors/reminders.dart';
import 'package:fhm_tagger/sensors/tilt.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('upright phone is level', () => expect(pitchDeg(0, 9.81, 0), closeTo(0, 1e-9)));
  test('45 degree up', () => expect(pitchDeg(0, 6.937, -6.937), closeTo(45, 0.01)));
  test('45 degree down', () => expect(pitchDeg(0, 6.937, 6.937), closeTo(-45, 0.01)));
  test('locks to depression', () {
    final r = clinoFromLocks(30, -10);
    expect(r.topDeg, 30);
    expect(r.bottomDeg, 10);
    expect(r.bottomIsDepression, isTrue);
    expect(clinoFromLocks(30, 5).bottomIsDepression, isFalse);
  });
  test('weather stale after 31 min', () {
    final t = DateTime(2026, 12, 8, 9);
    expect(weatherStale(null, t, 30), isTrue);
    expect(weatherStale(t, t.add(const Duration(minutes: 29)), 30), isFalse);
    expect(weatherStale(t, t.add(const Duration(minutes: 31)), 30), isTrue);
  });
}
