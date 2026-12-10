import 'diameter.dart';

enum TreeStatus { alive, dead, missing }

/// Hasil hitung satu pohon yang masuk ke rekap PU.
class TreeResult {
  final TreeStatus status;
  final MeasurePoint? point;
  final double? lbdsM2;
  final double? ik;
  final int? vcr;
  final String? deathCause;

  TreeResult({required this.status, this.point, this.lbdsM2, this.ik, this.vcr, this.deathCause}) {
    if (status == TreeStatus.alive && (point == null || lbdsM2 == null || ik == null || vcr == null)) {
      throw ArgumentError('Pohon hidup wajib punya titik ukur, LBDS, IK, dan VCR');
    }
    if (status != TreeStatus.alive && (deathCause == null || deathCause!.isEmpty)) {
      throw ArgumentError('Pohon mati/hilang wajib punya kode penyebab kematian');
    }
  }
}

/// Rekap satu PU (PRD §6.5). Indikator `null` bila tidak ada pohon hidup yang relevan.
class PuSummary {
  final double? lbdsDbh, lbdsDrc, ik, vcr;
  final int nDbh, nDrc, nDead, nTotal;
  final Map<String, int> deathCauses;

  const PuSummary({
    this.lbdsDbh,
    this.lbdsDrc,
    this.ik,
    this.vcr,
    this.nDbh = 0,
    this.nDrc = 0,
    this.nDead = 0,
    this.nTotal = 0,
    this.deathCauses = const {},
  });

  double get mortalityPct => nTotal == 0 ? 0 : nDead / nTotal * 100;
}

double? _mean(Iterable<double> xs) => xs.isEmpty ? null : xs.reduce((a, b) => a + b) / xs.length;

double? _perHa(Iterable<double> xs, double areaM2) => xs.isEmpty ? null : xs.reduce((a, b) => a + b) / (areaM2 / 10000);

/// [areaM2] = luas unit ukur; LBDS dilaporkan sebagai jumlah per hektare (PRD §6.0, §6.5).
PuSummary summarizePu(List<TreeResult> trees, {required double areaM2}) {
  final alive = trees.where((t) => t.status == TreeStatus.alive).toList();
  final dbh = alive.where((t) => t.point == MeasurePoint.dbh);
  final drc = alive.where((t) => t.point == MeasurePoint.drc);
  final causes = <String, int>{};
  for (final t in trees.where((t) => t.status != TreeStatus.alive)) {
    causes[t.deathCause!] = (causes[t.deathCause!] ?? 0) + 1;
  }
  return PuSummary(
    lbdsDbh: _perHa(dbh.map((t) => t.lbdsM2!), areaM2),
    lbdsDrc: _perHa(drc.map((t) => t.lbdsM2!), areaM2),
    ik: _mean(alive.map((t) => t.ik!)),
    vcr: _mean(alive.map((t) => t.vcr!.toDouble())),
    nDbh: dbh.length,
    nDrc: drc.length,
    nDead: trees.length - alive.length,
    nTotal: trees.length,
    deathCauses: causes,
  );
}
