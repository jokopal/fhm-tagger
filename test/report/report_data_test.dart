import 'package:fhm_tagger/core/geo.dart';
import 'package:fhm_tagger/core/scoring.dart';
import 'package:fhm_tagger/report/report_data.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures.dart';

void main() {
  late Fx fx;
  setUp(() async => fx = await Fx.create());
  tearDown(() => fx.db.close());

  test('buildReport rows for one plot', () async {
    final pe = await fx.period('S1', [3, 4, 5], deadInPu1: true);
    final d = await buildReport(fx.repo, pe);
    expect(d.projectName, 'Uji');
    expect(d.plots.single.code, 'Mawar');
    expect(d.plots.single.isFinal, isTrue);
    expect(d.trees.length, 4);
    expect(d.pus.length, 3);
    final pu1 = d.pus.firstWhere((p) => p.pu == '1');
    expect(pu1.nTotal, 2);
    expect(pu1.nDead, 1);
    expect(pu1.mortalityPct, 50);
    expect(pu1.deathCauses, {'600': 1});
    final rel = await fx.repo.scorePlotOf((await fx.db.select(fx.db.plots).getSingle()).id);
    expect(d.plots.single.rel.plotTotal, rel.plotTotal);
    final t1 = d.trees.firstWhere((t) => t.pu == '1' && t.tag == '1');
    expect(t1.points.single.ik, closeTo(3.51, 1e-9));
    expect(t1.points.single.wLocation, 1.8);
    expect(t1.treeLat, isNotNull);
    expect(d.meta.rules, isNotEmpty);
    expect(d.meta.settings.maxStems, 10);
  });

  test('trend with single period', () async {
    final pe = await fx.period('S1', [3, 4, 5]);
    final d = await buildReport(fx.repo, pe);
    final plotRows = d.trend.where((r) => r.pu == null).toList();
    expect(plotRows.length, 1);
    expect(plotRows.single.period, 'S1');
    expect(plotRows.single.relTotal, isNotNull);
    expect(plotRows.single.absTotal, isNotNull); // periode baseline dinilai dengan tabelnya sendiri
  });

  test('trend across two periods matches by plot and pu code', () async {
    await fx.period('S1', [3, 4, 5]);
    final pe2 = await fx.period('S2', [6, 7, 8]);
    final d = await buildReport(fx.repo, pe2);
    final rows = d.trend.where((r) => r.pu == '1').toList();
    expect(rows.map((r) => r.period), ['S1', 'S2']);
    expect(rows.last.absTotal, isNotNull);
    expect(d.plots.single.abs, isNotNull);
  });

  test('offsetPosition 100 m north', () {
    final (lat, lon) = offsetPosition(-3.5, 122.1, 100, 0);
    expect(lat - -3.5, closeTo(0.000899, 1e-6));
    expect(lon, closeTo(122.1, 1e-9));
    final (_, lonE) = offsetPosition(0, 0, 100, 90);
    expect(lonE, closeTo(0.000899, 1e-6));
  });

  test('plot level indicator scores and weakest', () async {
    final pe = await fx.period('S1', [3, 4, 5]);
    final d = await buildReport(fx.repo, pe);
    final s = d.plots.single.rel;
    expect(s.plotProd, isNotNull);
    expect(s.plotIk, isNotNull);
    expect(s.plotVcr, isNotNull);
    expect(s.plotWeakest, isNotEmpty);
    expect(s.plotWeakest.first, isA<Indicator>());
  });
}
