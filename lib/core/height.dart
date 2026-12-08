import 'dart:math';

/// Skala klinometer (PRD §6.2).
enum AngleUnit { degree, percent }

/// Nilai tan dari bacaan klinometer. Skala % sudah berupa tan × 100.
double tanOf(double value, AngleUnit unit) =>
    unit == AngleUnit.percent ? value / 100 : tan(value * pi / 180);

/// Jarak datar = jarak miring × cos(sudut lereng °).
double horizontalDistance(double slopeDistanceM, double slopeDeg) {
  if (slopeDistanceM <= 0) throw ArgumentError('Jarak harus > 0 m');
  return slopeDistanceM * cos(slopeDeg * pi / 180);
}

/// H = D × (tan θa ± tan θb): + bila θb depresi, − bila θb elevasi.
double treeHeight({
  required double distanceM,
  required double top,
  required double bottom,
  required bool bottomIsDepression,
  required AngleUnit unit,
}) {
  if (distanceM <= 0) throw ArgumentError('Jarak datar harus > 0 m');
  final b = tanOf(bottom, unit);
  final h = distanceM * (tanOf(top, unit) + (bottomIsDepression ? b : -b));
  if (h <= 0) throw ArgumentError('Tinggi hasil hitung ≤ 0: periksa sudut atas/bawah');
  return h;
}
