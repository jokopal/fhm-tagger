import 'dart:math';

/// Titik ukur diameter (PRD §6.1).
enum MeasurePoint { dbh, drc }

/// Tinggi < 1,3 m → DRC, selain itu DBH.
MeasurePoint measurePointForHeight(double heightM) {
  if (heightM <= 0) throw ArgumentError('Tinggi pohon harus > 0 m');
  return heightM < 1.3 ? MeasurePoint.drc : MeasurePoint.dbh;
}

/// d = keliling ÷ π (cm).
double diameterFromCircumference(double circumferenceCm) {
  if (circumferenceCm <= 0) throw ArgumentError('Keliling harus > 0 cm');
  return circumferenceCm / pi;
}

/// Multibatang: d = √(d1² + … + dn²) (cm).
double combinedDiameter(List<double> diametersCm) {
  if (diametersCm.isEmpty) throw ArgumentError('Minimal satu diameter batang');
  if (diametersCm.any((d) => d <= 0)) throw ArgumentError('Diameter harus > 0 cm');
  return sqrt(diametersCm.fold<double>(0, (s, d) => s + d * d));
}

/// LBDS = ¼ × π × d² (cm²).
double lbdsCm2(double diameterCm) {
  if (diameterCm <= 0) throw ArgumentError('Diameter harus > 0 cm');
  return pi / 4 * diameterCm * diameterCm;
}

double cm2ToM2(double cm2) => cm2 / 10000;
