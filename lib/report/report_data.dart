import '../core/geo.dart';

import 'package:drift/drift.dart' show BooleanExpressionOperators, OrderingTerm;

import '../core/damage.dart';
import '../core/diameter.dart';
import '../core/plot_scoring.dart';
import '../core/pu_summary.dart';
import '../data/repo.dart';
import 'metadata.dart';

class PointRow {
  final int location;
  final String typeCode;
  final double severity, wLocation, wType, wSeverity, ik;
  final bool belowThreshold;
  const PointRow(this.location, this.typeCode, this.severity, this.wLocation, this.wType, this.wSeverity, this.ik, this.belowThreshold);
}

class TreeRow {
  final String plot, pu, tag, species, status, observer;
  final String? deathCause, note;
  final double? distanceM, azimuthDeg, heightM, crownBaseM, diameterCm, lbdsCm2;
  final String? point;
  final double? luxOutside, luxUnder, rN, rE, rS, rW, dieback, lcr, transparency, density, crownDiameter, ik;
  final List<int>? crownClasses;
  final int? vcr;
  final List<PointRow> points;
  final bool doubtful, complete;
  final double? puLat, puLon, treeLat, treeLon;
  const TreeRow({
    required this.plot, required this.pu, required this.tag, required this.species, required this.status, required this.observer,
    this.deathCause, this.note, this.distanceM, this.azimuthDeg, this.heightM, this.crownBaseM, this.diameterCm, this.lbdsCm2,
    this.point, this.luxOutside, this.luxUnder, this.rN, this.rE, this.rS, this.rW, this.dieback, this.lcr, this.transparency,
    this.density, this.crownDiameter, this.ik, this.crownClasses, this.vcr, this.points = const [], this.doubtful = false,
    this.complete = false, this.puLat, this.puLon, this.treeLat, this.treeLon,
  });
}

class PuRow {
  final String plot, pu, observer;
  final double? lat, lon, accuracyM, slopeDeg;
  final PuSummary summary;
  final PuScore rel;
  final PuScore? abs;

  /// Mortalitas dari SEMUA pohon tercatat (termasuk yang belum lengkap), sama dengan Tren (PRD §6.5).
  final int nTotal, nDead;
  final Map<String, int> deathCauses;
  const PuRow(this.plot, this.pu, this.observer, this.lat, this.lon, this.accuracyM, this.slopeDeg, this.summary, this.rel, this.abs,
      {required this.nTotal, required this.nDead, required this.deathCauses});
  double get mortalityPct => nTotal == 0 ? 0 : nDead / nTotal * 100;
}

class TrendRow {
  final String plot;
  final String? pu;
  final String period;
  final double? relTotal, absTotal, mortalityPct;

  /// FINAL / SEMENTARA plot pada periode itu.
  final bool isFinal;
  const TrendRow(this.plot, this.pu, this.period, this.relTotal, this.absTotal, this.mortalityPct, {this.isFinal = false});
}

class PlotReport {
  final String code;
  final PlotScore rel;
  final PlotScore? abs;
  final bool isFinal;
  const PlotReport(this.code, this.rel, this.abs, this.isFinal);
}

class ReportData {
  final Metadata meta;
  final String projectName, periodName;
  final List<PlotReport> plots;
  final List<TreeRow> trees;
  final List<PuRow> pus;
  final List<TrendRow> trend;
  const ReportData(this.meta, this.projectName, this.periodName, this.plots, this.trees, this.pus, this.trend);
}

Future<ReportData> buildReport(Repo repo, String periodId) async {
  final db = repo.db;
  final period = await (db.select(db.periods)..where((p) => p.id.equals(periodId))).getSingle();
  final project = await repo.project(period.projectId);
  final settings = await repo.settingsOf(project.id);
  final species = {for (final s in await db.select(db.species).get()) s.id: s.name};
  final plots = await (db.select(db.plots)..where((p) => p.periodId.equals(periodId))..orderBy([(p) => OrderingTerm.asc(p.code)])).get();

  final plotReports = <PlotReport>[];
  final trees = <TreeRow>[];
  final puRows = <PuRow>[];
  final blocks = <(String, String)>[];
  String num(double v) => (v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1)).replaceAll('.', ',');
  for (final plot in plots) {
    if (!settings.isFhm) {
      final (n, area, intensity) = await repo.blockSampling(plot.id);
      if (plot.gridA != null) blocks.add(('Blok ${plot.code} · jarak a × b (m)', '${num(plot.gridA!)} × ${num(plot.gridB!)}'));
      if (area > 0) {
        blocks.add(('Blok ${plot.code} · intensitas sampling', '${num(intensity)} % ($n plot, luas ${(area / 10000).toStringAsFixed(2)} ha)'));
      }
      for (final pu in await (db.select(db.pus)..where((p) => p.plotId.equals(plot.id) & p.skipReason.isNotNull())).get()) {
        blocks.add(('Non-plot ${plot.code}/${pu.code}', pu.skipReason!));
      }
    }
    final rel = await repo.scorePlotOf(plot.id);
    final abs = await repo.hasBaseline(plot.id) ? await repo.scorePlotOf(plot.id, absolute: true) : null;
    plotReports.add(PlotReport(plot.code, rel, abs, await repo.isPlotFinal(plot.id)));
    final pus = await (db.select(db.pus)
          ..where((p) => p.plotId.equals(plot.id) & p.skipReason.isNull() & p.planned.equals(false))
          ..orderBy([(p) => OrderingTerm.asc(p.code)]))
        .get();
    for (final pu in pus) {
      final evals = await repo.evaluatePu(pu.id);
      final counted = evals.where((e) => !e.$2.excluded).toList();
      final dead = counted.where((e) => e.$1.status != 'alive').toList();
      final causes = <String, int>{};
      for (final (m, _) in dead) {
        if (m.deathCause != null) causes[m.deathCause!] = (causes[m.deathCause!] ?? 0) + 1;
      }
      puRows.add(PuRow(plot.code, pu.code, pu.observer, pu.lat, pu.lon, pu.accuracyM, pu.slopeDeg,
          summarizePu(areaM2: settings.unitAreaM2, evals.map((e) => e.$2.result).whereType<TreeResult>().toList()), rel.pus[pu.code]!, abs?.pus[pu.code],
          nTotal: counted.length, nDead: dead.length, deathCauses: causes));
      for (final (m, e) in evals) {
        final pts = await (db.select(db.damagePoints)..where((d) => d.measurementId.equals(m.id))..orderBy([(d) => OrderingTerm.asc(d.idx)])).get();
        final types = await repo.damageTypesOf(project.id);
        final pointRows = <PointRow>[];
        for (final (i, p) in pts.indexed) {
          final r = i < e.points.length ? e.points[i] : null;
          final t = types[p.typeCode];
          pointRows.add(PointRow(p.location, p.typeCode, p.severity, locationWeight(p.location), t?.weight ?? 0,
              severityWeight(p.severity), r?.ik ?? 0, r?.belowThreshold ?? false));
        }
        double? tLat, tLon;
        if (pu.lat != null && pu.lon != null && m.distanceM != null && m.azimuthDeg != null) {
          (tLat, tLon) = offsetPosition(pu.lat!, pu.lon!, m.distanceM!, m.azimuthDeg!);
        } else if (pu.lat != null && pu.lon != null) {
          (tLat, tLon) = (pu.lat, pu.lon);
        }
        trees.add(TreeRow(
          plot: plot.code, pu: pu.code, tag: m.tagNo,
          species: m.speciesId != null ? (species[m.speciesId] ?? '') : (m.speciesOther ?? ''),
          status: m.status, observer: m.observer, deathCause: m.deathCause, note: m.note,
          distanceM: m.distanceM, azimuthDeg: m.azimuthDeg, heightM: m.heightM, crownBaseM: m.crownBaseM,
          diameterCm: e.diameterCm, lbdsCm2: e.lbdsCm2,
          point: e.point == null ? null : (e.point == MeasurePoint.dbh ? 'DBH' : 'DRC'),
          luxOutside: m.luxOutside, luxUnder: m.luxUnder, rN: m.rN, rE: m.rE, rS: m.rS, rW: m.rW, dieback: m.dieback,
          lcr: e.lcr, transparency: e.transparency, density: e.density, crownDiameter: e.crownDiameter, ik: e.ik,
          crownClasses: e.crownClasses, vcr: e.vcr, points: pointRows, doubtful: m.doubtful, complete: e.result != null,
          puLat: pu.lat, puLon: pu.lon, treeLat: tLat, treeLon: tLon,
        ));
      }
    }
  }

  // Tren: semua periode proyek, dicocokkan lewat kode plot & kode PU.
  final periods = await (db.select(db.periods)..where((p) => p.projectId.equals(project.id))..orderBy([(p) => OrderingTerm.asc(p.createdAt)])).get();
  final trend = <TrendRow>[];
  for (final code in plots.map((p) => p.code)) {
    for (final pe in periods) {
      final plot = await (db.select(db.plots)..where((p) => p.periodId.equals(pe.id) & p.code.equals(code))).getSingleOrNull();
      if (plot == null) continue;
      final rel = await repo.scorePlotOf(plot.id);
      final abs = await repo.hasBaseline(plot.id) ? await repo.scorePlotOf(plot.id, absolute: true) : null;
      final pus = await (db.select(db.pus)
            ..where((p) => p.plotId.equals(plot.id) & p.skipReason.isNull() & p.planned.equals(false))
            ..orderBy([(p) => OrderingTerm.asc(p.code)]))
          .get();
      final fin = await repo.isPlotFinal(plot.id);
      var dead = 0, total = 0;
      final puTrend = <TrendRow>[];
      for (final pu in pus) {
        final ms = (await repo.evaluatePu(pu.id)).where((e) => !e.$2.excluded).map((e) => e.$1).toList();
        final nDead = ms.where((m) => m.status != 'alive').length;
        dead += nDead;
        total += ms.length;
        puTrend.add(TrendRow(code, pu.code, pe.name, rel.pus[pu.code]?.total, abs?.pus[pu.code]?.total,
            ms.isEmpty ? null : nDead / ms.length * 100, isFinal: fin));
      }
      trend.add(TrendRow(code, null, pe.name, rel.plotTotal, abs?.plotTotal, total == 0 ? null : dead / total * 100, isFinal: fin));
      trend.addAll(puTrend);
    }
  }

  final types = await (db.select(db.damageTypes)..where((t) => t.projectId.equals(project.id))..orderBy([(t) => OrderingTerm.asc(t.code)])).get();
  return ReportData(Metadata(settings, repo.now(), repo.observer(), types, blocks), project.name, period.name, plotReports, trees, puRows, trend);
}
