import 'dart:math' as math;

import 'eps.dart';

export 'eps.dart';

/// Tabel 10 kelas (PRD §6.6). Nilai tepat di batas mendapat skor lebih tinggi.
class ClassTable {
  final double min, max;
  final bool ascending;

  const ClassTable(this.min, this.max, {required this.ascending});

  factory ClassTable.fromValues(Iterable<double> values, {required bool ascending}) {
    if (values.isEmpty) throw ArgumentError('Tabel kelas butuh minimal satu nilai');
    return ClassTable(values.reduce(math.min), values.reduce(math.max), ascending: ascending);
  }

  double get width => (max - min) / 10;

  /// Skor 1–10; di luar rentang (skor absolut) dibatasi ke 1 atau 10.
  /// Lebar ≈ 0: nilai setara/lebih baik dari tabel → 10, lebih buruk → 1
  /// (supaya baseline beku berlebar 0 tetap bisa menunjukkan penurunan).
  int score(double v) {
    if (max - min <= kEps) {
      final atOrBetter = ascending ? v >= max - kEps : v <= min + kEps;
      return atOrBetter ? 10 : 1;
    }
    final steps = ascending ? (v - min) / width : (max - v) / width;
    return ((steps + kEps).floor() + 1).clamp(1, 10);
  }
}

/// Skor produktivitas PU: rata-rata skor DBH & DRC berbobot jumlah pohon.
double productivityScore({int nDbh = 0, num? sDbh, int nDrc = 0, num? sDrc}) {
  final hasDbh = nDbh > 0 && sDbh != null;
  final hasDrc = nDrc > 0 && sDrc != null;
  if (!hasDbh && !hasDrc) throw ArgumentError('Tidak ada kelompok DBH/DRC untuk diskor');
  final n = (hasDbh ? nDbh : 0) + (hasDrc ? nDrc : 0);
  return ((hasDbh ? nDbh * sDbh : 0) + (hasDrc ? nDrc * sDrc : 0)) / n;
}

/// Pembulatan 0,5 ke atas (toleransi kEps untuk hasil rata-rata float).
int roundHalfUp(double v) => (v + 0.5 + kEps).floor();

enum HealthClass { sangatRendah, rendah, sedang, tinggi, sangatTinggi }

HealthClass healthClass(double total) {
  final t = roundHalfUp(total);
  if (t <= 6) return HealthClass.sangatRendah;
  if (t <= 12) return HealthClass.rendah;
  if (t <= 18) return HealthClass.sedang;
  if (t <= 24) return HealthClass.tinggi;
  return HealthClass.sangatTinggi;
}

/// Label skor indikator 1–10 (dari rekap Excel pengguna).
String indicatorLabel(int score) {
  if (score >= 9) return 'Sangat sehat';
  if (score >= 7) return 'Sehat';
  if (score >= 5) return 'Kurang sehat';
  if (score >= 3) return 'Sakit';
  return 'Sangat sakit';
}

enum Indicator { productivity, damage, crown }

/// Semua indikator yang sama-sama bernilai terendah.
List<Indicator> weakest(Map<Indicator, double> scores) {
  if (scores.isEmpty) return const [];
  final low = scores.values.reduce(math.min);
  return [for (final e in scores.entries) if ((e.value - low).abs() <= kEps) e.key];
}
