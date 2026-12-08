import 'dart:math';

/// Sudut bidik kamera belakang terhadap horizontal (°) dari akselerometer.
/// HP tegak = 0°, mendongak = positif, menunduk = negatif.
double pitchDeg(double ax, double ay, double az) => atan2(-az, sqrt(ax * ax + ay * ay)) * 180 / pi;

class ClinoReading {
  final double topDeg, bottomDeg;
  final bool bottomIsDepression;
  const ClinoReading(this.topDeg, this.bottomDeg, this.bottomIsDepression);
}

/// Dua bacaan terkunci (puncak & pangkal) → masukan rumus tinggi pohon.
ClinoReading clinoFromLocks(double topPitch, double bottomPitch) =>
    ClinoReading(topPitch, bottomPitch.abs(), bottomPitch < 0);
