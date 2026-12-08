import 'package:fhm_tagger/core/damage.dart';
import 'package:fhm_tagger/core/plot_scoring.dart';
import 'package:fhm_tagger/core/pu_summary.dart';
import 'package:fhm_tagger/core/scoring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  PuSummary pu({double? dbh, double? drc, int nDbh = 0, int nDrc = 0, double? ik, double? vcr}) =>
      PuSummary(lbdsDbh: dbh, lbdsDrc: drc, nDbh: nDbh, nDrc: nDrc, ik: ik, vcr: vcr, nTotal: nDbh + nDrc);

  test('skor relatif 3 PU', () {
    final r = scorePlot({
      'A': pu(drc: 0.001, nDrc: 5, ik: 2, vcr: 2),
      'B': pu(drc: 0.002, nDrc: 5, ik: 1, vcr: 3),
      'C': pu(drc: 0.003, nDrc: 5, ik: 0, vcr: 4),
    });
    expect(r.pus['C']!.total, 30);
    expect(r.pus['A']!.total, 3);
    expect(r.pus['B']!.total, 18);
    expect(r.plotTotal, 17);
    expect(r.plotClass, HealthClass.sedang);
    expect(r.pus['A']!.cls, HealthClass.sangatRendah);
  });
  test('single-PU group scores 10', () {
    final r = scorePlot({
      'A': pu(drc: 0.002, nDrc: 3, dbh: 0.01, nDbh: 1, ik: 0, vcr: 4),
      'B': pu(drc: 0.001, nDrc: 4, ik: 1, vcr: 3),
    });
    expect(r.pus['A']!.sDbh, 10);
    expect(r.pus['A']!.sProd, closeTo((3 * 10 + 1 * 10) / 4, 1e-9));
    expect(r.pus['B']!.sDbh, isNull);
  });
  test('plot skips PU without live trees', () {
    final r = scorePlot({'A': pu(drc: 0.001, nDrc: 2, ik: 0, vcr: 4), 'X': pu()});
    expect(r.pus['X']!.total, isNull);
    expect(r.pus['X']!.cls, isNull);
    expect(r.plotTotal, 30);
  });
  test('indikator terlemah per PU', () {
    final r = scorePlot({
      'A': pu(drc: 0.003, nDrc: 5, ik: 2, vcr: 4),
      'B': pu(drc: 0.001, nDrc: 5, ik: 0, vcr: 2),
    });
    expect(r.pus['A']!.weakest, [Indicator.damage]);
    expect(r.pus['B']!.weakest, [Indicator.productivity, Indicator.crown]);
  });
  test('skor absolut memakai baseline beku', () {
    final base = scorePlot({'A': pu(drc: 0.001, nDrc: 5, ik: 2, vcr: 2), 'B': pu(drc: 0.003, nDrc: 5, ik: 0, vcr: 4)}).tables;
    final now = scorePlot({'A': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2), 'B': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2)}, baseline: base);
    expect(now.pus['A']!.sDrc, 6);
    final rel = scorePlot({'A': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2), 'B': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2)});
    expect(rel.pus['A']!.sDrc, 10);
  });
  test('baseline tanpa kelompok DBH memakai data saat ini', () {
    final base = scorePlot({'A': pu(drc: 0.001, nDrc: 5, ik: 0, vcr: 4)}).tables;
    expect(base.dbh, isNull);
    final now = scorePlot({'A': pu(drc: 0.001, nDrc: 5, dbh: 0.02, nDbh: 1, ik: 0, vcr: 4)}, baseline: base);
    expect(now.pus['A']!.sDbh, 10);
  });
  test('same real IK from different weights scores equally', () {
    final t = {for (final d in defaultDamageTypes) d.code: d};
    final ikA = treeIk(const [DamagePoint(location: 1, typeCode: '07', severity: 85)], t);
    final ikB = treeIk(const [DamagePoint(location: 1, typeCode: '13', severity: 25)], t);
    final r = scorePlot({'A': pu(drc: 0.002, nDrc: 1, ik: ikA, vcr: 4), 'B': pu(drc: 0.002, nDrc: 1, ik: ikB, vcr: 4)});
    expect(r.pus['A']!.sIk, 10);
    expect(r.pus['B']!.sIk, 10);
  });
}
