import 'eps.dart';

/// Nisbah tajuk hidup (%) = (H − TBBC) ÷ H × 100.
double liveCrownRatio(double heightM, double crownBaseM) {
  if (heightM <= 0) throw ArgumentError('Tinggi pohon harus > 0 m');
  if (crownBaseM < 0 || crownBaseM > heightM) throw ArgumentError('Tinggi dasar tajuk harus 0 sampai tinggi pohon');
  return (heightM - crownBaseM) / heightM * 100;
}

class CanopyLight {
  final double transparency;
  final double density;
  const CanopyLight(this.transparency) : density = 100 - transparency;
}

/// Transparansi = bawah ÷ luar × 100; kerapatan = 100 − transparansi.
CanopyLight fromLux(double outside, double under) {
  if (outside <= 0) throw ArgumentError('Lux luar tajuk harus > 0');
  if (under < 0) throw ArgumentError('Lux bawah tajuk tidak boleh negatif');
  if (under > outside) throw ArgumentError('Lux bawah tajuk lebih besar dari luar: ukur ulang');
  return CanopyLight(under / outside * 100);
}

/// Densiometer sferis: bukaan = titik terang × 1,04 (24 kotak) atau × 1 (25 kotak).
CanopyLight fromDensiometer(int brightSpots, {bool grid25 = false}) {
  final opening = brightSpots * (grid25 ? 1.0 : 1.04);
  if (brightSpots < 0 || opening > 100) throw ArgumentError('Jumlah titik terang di luar rentang');
  return CanopyLight(opening);
}

bool luxGapTooLong(DateTime a, DateTime b, {Duration max = const Duration(seconds: 60)}) =>
    a.difference(b).abs() > max;

/// Diameter tajuk = 2 × rata-rata jari-jari U, T, S, B.
double crownDiameter(List<double> radiiNesw) {
  if (radiiNesw.length != 4 || radiiNesw.any((r) => r < 0)) {
    throw ArgumentError('Isi 4 jari-jari tajuk (U, T, S, B) ≥ 0 m');
  }
  return 2 * radiiNesw.reduce((a, b) => a + b) / 4;
}

enum CrownParam { liveCrownRatio, density, transparency, dieback, diameter }

/// Kelas Baik 3 / Sedang 2 / Jelek 1 (PRD §6.4).
int crownClass(CrownParam p, double v) {
  int higherBetter(double good, double mid) => v >= good - kEps ? 3 : (v >= mid - kEps ? 2 : 1);
  int lowerBetter(double good, double mid) => v <= good + kEps ? 3 : (v <= mid + kEps ? 2 : 1);
  return switch (p) {
    CrownParam.liveCrownRatio => higherBetter(40, 20),
    CrownParam.density => higherBetter(55, 25),
    CrownParam.transparency => lowerBetter(45, 70),
    CrownParam.dieback => lowerBetter(5, 25),
    CrownParam.diameter => higherBetter(10.1, 2.5),
  };
}

/// VCR 1–4 dari 5 kelas tajuk (PRD §6.4, Tabel 5 Grace).
int vcr(List<int> classes) {
  if (classes.length != 5 || classes.any((c) => c < 1 || c > 3)) {
    throw ArgumentError('VCR butuh tepat 5 kelas bernilai 1–3');
  }
  final ones = classes.where((c) => c == 1).length;
  final twos = classes.where((c) => c == 2).length;
  if (ones == 5) return 1;
  if (ones > 0) return 2;
  return twos <= 1 ? 4 : 3;
}
