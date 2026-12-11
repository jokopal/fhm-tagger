import 'dart:convert';

import 'pu_summary.dart';
import 'scoring.dart';

/// Tabel kelas satu plot. Dari periode pertama → dibekukan sebagai baseline (PRD §6.7).
class PlotBaseline {
  final ClassTable? dbh, drc, ik, vcr;
  const PlotBaseline({this.dbh, this.drc, this.ik, this.vcr});
}

class PuScore {
  final int? sDbh, sDrc, sIk, sVcr;
  final double? sProd, total;
  final HealthClass? cls;
  final List<Indicator> weakest;
  const PuScore({this.sDbh, this.sDrc, this.sIk, this.sVcr, this.sProd, this.total, this.cls, this.weakest = const []});
}

class PlotScore {
  final Map<String, PuScore> pus;
  final double? plotTotal;
  final HealthClass? plotClass;
  final PlotBaseline tables;

  /// Rata-rata skor indikator PU yang dinilai, dan indikator terlemah tingkat plot.
  final double? plotProd, plotIk, plotVcr;
  final List<Indicator> plotWeakest;

  /// Jumlah unit pembanding skor relatif (plot dalam blok, atau klaster dalam periode).
  final int units;
  const PlotScore(this.pus, this.plotTotal, this.plotClass, this.tables,
      {this.plotProd, this.plotIk, this.plotVcr, this.plotWeakest = const [], this.units = 0});
}

/// Skor PU & plot (PRD §6.6). Tanpa [baseline] = relatif; dengan [baseline] = absolut.
PlotScore scorePlot(Map<String, PuSummary> pus, {PlotBaseline? baseline}) {
  ClassTable? table(ClassTable? frozen, double? Function(PuSummary) pick, {required bool ascending}) {
    if (frozen != null) return frozen;
    final values = pus.values.map(pick).whereType<double>();
    return values.isEmpty ? null : ClassTable.fromValues(values, ascending: ascending);
  }

  final tables = PlotBaseline(
    dbh: table(baseline?.dbh, (p) => p.lbdsDbh, ascending: true),
    drc: table(baseline?.drc, (p) => p.lbdsDrc, ascending: true),
    ik: table(baseline?.ik, (p) => p.ik, ascending: false),
    vcr: table(baseline?.vcr, (p) => p.vcr, ascending: true),
  );

  final scores = <String, PuScore>{};
  for (final MapEntry(:key, value: p) in pus.entries) {
    if (p.ik == null || p.vcr == null || (p.lbdsDbh == null && p.lbdsDrc == null)) {
      scores[key] = const PuScore();
      continue;
    }
    final sDbh = p.lbdsDbh == null ? null : tables.dbh!.score(p.lbdsDbh!);
    final sDrc = p.lbdsDrc == null ? null : tables.drc!.score(p.lbdsDrc!);
    final sIk = tables.ik!.score(p.ik!);
    final sVcr = tables.vcr!.score(p.vcr!);
    final sProd = productivityScore(nDbh: p.nDbh, sDbh: sDbh, nDrc: p.nDrc, sDrc: sDrc);
    final total = sProd + sIk + sVcr;
    scores[key] = PuScore(
      sDbh: sDbh,
      sDrc: sDrc,
      sIk: sIk,
      sVcr: sVcr,
      sProd: sProd,
      total: total,
      cls: healthClass(total),
      weakest: weakest({Indicator.productivity: sProd, Indicator.damage: sIk.toDouble(), Indicator.crown: sVcr.toDouble()}),
    );
  }

  final totals = scores.values.map((s) => s.total).whereType<double>().toList();
  final plotTotal = totals.isEmpty ? null : totals.reduce((a, b) => a + b) / totals.length;
  double? mean(Iterable<num?> xs) {
    final v = xs.whereType<num>().toList();
    return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
  }

  final scored = scores.values.where((s) => s.total != null);
  final prod = mean(scored.map((s) => s.sProd)), ik = mean(scored.map((s) => s.sIk)), vc = mean(scored.map((s) => s.sVcr));
  return PlotScore(scores, plotTotal, plotTotal == null ? null : healthClass(plotTotal), tables,
      units: totals.length,
      plotProd: prod,
      plotIk: ik,
      plotVcr: vc,
      plotWeakest: prod == null ? const [] : weakest({Indicator.productivity: prod, Indicator.damage: ik!, Indicator.crown: vc!}));
}

Map<String, Object?>? _tableToMap(ClassTable? t) => t == null ? null : {'min': t.min, 'max': t.max, 'ascending': t.ascending};

ClassTable? _tableFromMap(Object? m) {
  if (m == null) return null;
  final x = m as Map<String, dynamic>;
  return ClassTable((x['min'] as num).toDouble(), (x['max'] as num).toDouble(), ascending: x['ascending'] as bool);
}

String baselineToJson(PlotBaseline b) => jsonEncode({
      'dbh': _tableToMap(b.dbh),
      'drc': _tableToMap(b.drc),
      'ik': _tableToMap(b.ik),
      'vcr': _tableToMap(b.vcr),
    });

PlotBaseline baselineFromJson(String s) {
  final m = jsonDecode(s) as Map<String, dynamic>;
  return PlotBaseline(dbh: _tableFromMap(m['dbh']), drc: _tableFromMap(m['drc']), ik: _tableFromMap(m['ik']), vcr: _tableFromMap(m['vcr']));
}
