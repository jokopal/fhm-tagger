import 'package:fhm_tagger/core/diameter.dart';
import 'package:fhm_tagger/core/pu_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TreeResult alive(MeasurePoint p, double l, double ik, int v) =>
      TreeResult(status: TreeStatus.alive, point: p, lbdsM2: l, ik: ik, vcr: v);

  test('DBH dan DRC tidak digabung', () {
    final s = summarizePu(areaM2: 10000, [
      alive(MeasurePoint.drc, 0.002, 1, 3),
      alive(MeasurePoint.drc, 0.004, 0, 4),
      alive(MeasurePoint.dbh, 0.010, 2, 2),
    ]);
    expect(s.lbdsDrc, closeTo(0.006, 1e-12)); // jumlah per hektare
    expect(s.lbdsDbh, closeTo(0.010, 1e-12));
    expect(s.nDrc, 2);
    expect(s.nDbh, 1);
    expect(s.ik, closeTo(1.0, 1e-12));
    expect(s.vcr, closeTo(3.0, 1e-12));
    expect(s.mortalityPct, 0);
  });
  test('T23 pohon mati', () {
    final s = summarizePu(areaM2: 10000, [alive(MeasurePoint.dbh, 0.01, 0, 4), TreeResult(status: TreeStatus.dead, deathCause: '600')]);
    expect(s.lbdsDbh, 0.01);
    expect(s.lbdsDrc, isNull);
    expect(s.mortalityPct, 50);
    expect(s.deathCauses, {'600': 1});
  });
  test('PU with all trees dead has null indicators', () {
    final s = summarizePu(areaM2: 10000, [TreeResult(status: TreeStatus.missing, deathCause: '800')]);
    expect(s.ik, isNull);
    expect(s.vcr, isNull);
    expect(s.lbdsDbh, isNull);
    expect(s.mortalityPct, 100);
  });
  test('PU kosong', () {
    final s = summarizePu(areaM2: 10000, []);
    expect(s.nTotal, 0);
    expect(s.mortalityPct, 0);
  });
  test('mati tanpa kode penyebab ditolak', () => expect(() => TreeResult(status: TreeStatus.dead), throwsArgumentError));
  test('hidup tanpa ukuran ditolak', () => expect(() => TreeResult(status: TreeStatus.alive, point: MeasurePoint.dbh), throwsArgumentError));
  test('LBDS per hektare memakai luas unit', () {
    final tree = [alive(MeasurePoint.dbh, 0.0176715, 0, 4)];
    expect(summarizePu(tree, areaM2: 168.334).lbdsDbh, closeTo(1.0498, 1e-4));
    expect(summarizePu(tree, areaM2: 673.336).lbdsDbh, closeTo(0.2624, 1e-4));
  });
}
