import 'dart:math';

/// Dasar perhitungan persen keparahan (PRD §6.3).
enum SeverityBasis { circumference, roots, crown, branches, foliage, free }

class DamageType {
  final String code;
  final String name;

  /// Ambang minimum (%). `null` = tanpa ambang.
  final double? threshold;
  final SeverityBasis basis;
  final double weight;
  final bool requiresNote;

  const DamageType(this.code, this.name, this.threshold, this.basis, this.weight, {this.requiresNote = false});
}

/// Tabel tipe kerusakan bawaan, PRD §6.3.
const List<DamageType> defaultDamageTypes = [
  DamageType('01', 'Kanker, puru', 20, SeverityBasis.circumference, 1.9),
  DamageType('02', 'Konk, tubuh buah, pelapukan', null, SeverityBasis.circumference, 1.7),
  DamageType('03', 'Luka terbuka', 20, SeverityBasis.circumference, 1.5),
  DamageType('04', 'Resinosis/gumosis', 20, SeverityBasis.circumference, 1.5),
  DamageType('05', 'Batang pecah', null, SeverityBasis.circumference, 2.0),
  DamageType('06', 'Sarang rayap', 20, SeverityBasis.circumference, 1.7),
  DamageType('07', 'Liana berkayu', 20, SeverityBasis.circumference, 1.0),
  DamageType('11', 'Batang/akar patah < 0,91 m', null, SeverityBasis.roots, 2.0),
  DamageType('12', 'Brum akar/batang', null, SeverityBasis.roots, 1.6),
  DamageType('13', 'Akar patah/mati > 0,91 m', 20, SeverityBasis.roots, 1.5),
  DamageType('20', 'Liana (tajuk)', 20, SeverityBasis.crown, 1.0),
  DamageType('21', 'Mati pucuk dominan', 1, SeverityBasis.crown, 1.3),
  DamageType('22', 'Cabang patah/mati', 20, SeverityBasis.branches, 1.0),
  DamageType('23', 'Percabangan/brum berlebihan', 20, SeverityBasis.branches, 1.0),
  DamageType('24', 'Daun/pucuk/tunas rusak', 30, SeverityBasis.foliage, 1.0),
  DamageType('25', 'Daun berubah warna', 30, SeverityBasis.foliage, 1.0),
  DamageType('31', 'Lain-lain', null, SeverityBasis.free, 1.0, requiresNote: true),
];

double locationWeight(int location) => switch (location) {
      0 => 0,
      1 || 2 => 2.0,
      3 || 4 => 1.8,
      5 => 1.6,
      6 => 1.2,
      7 || 8 || 9 => 1.0,
      _ => throw ArgumentError('Kode lokasi harus 0–9'),
    };

const _severityWeights = [1.0, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9];

/// < 1% → 0; 1–9 → 1,0; 10–19 → 1,1; … ; ≥ 90 → 1,9.
double severityWeight(double percent) {
  if (percent < 0 || percent > 100) throw ArgumentError('Keparahan harus 0–100%');
  if (percent < 1) return 0;
  return _severityWeights[min(9, percent ~/ 10)];
}

class DamagePoint {
  final int location;
  final String typeCode;
  final double severity;
  const DamagePoint({required this.location, required this.typeCode, required this.severity});
}

class PointResult {
  final double ik;
  final bool belowThreshold;
  const PointResult(this.ik, this.belowThreshold);
}

/// IK titik = bobot lokasi × bobot tipe × bobot keparahan, dengan gerbang ambang.
PointResult evaluatePoint(DamagePoint p, Map<String, DamageType> types) {
  final type = types[p.typeCode];
  if (type == null) throw ArgumentError('Kode tipe kerusakan tidak dikenal: ${p.typeCode}');
  final sw = severityWeight(p.severity);
  if (type.threshold != null && p.severity < type.threshold!) return const PointResult(0, true);
  return PointResult(locationWeight(p.location) * type.weight * sw, false);
}

/// IK pohon = IK titik terbesar (adaptasi; ITTO menjumlahkan). Maks 3 titik.
double treeIk(List<DamagePoint> points, Map<String, DamageType> types) {
  if (points.length > 3) throw ArgumentError('Maksimal 3 titik kerusakan per pohon');
  return points.fold<double>(0, (m, p) => max(m, evaluatePoint(p, types).ik));
}

/// Kombinasi lokasi–tipe yang janggal (hanya untuk peringatan).
bool isOddPair(int location, String typeCode) {
  final code = int.tryParse(typeCode) ?? -1;
  if ((code == 24 || code == 25) && location != 8 && location != 9) return true;
  if (code >= 1 && code <= 7 && location >= 7) return true;
  return false;
}
