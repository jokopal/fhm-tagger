import 'dart:math';

const earthR = 6371008.8;
const _rad = pi / 180;

/// Jarak antarpusat subplot FHM (m) dan azimut Subplot 2–4 dari Subplot 1.
const subplotSpacingM = 36.6;
const subplotAzimuths = [360.0, 120.0, 240.0];

/// Titik sejauh [distM] meter pada azimut [azimuthDeg] dari (lat, lon).
(double, double) offsetPosition(double lat, double lon, double distM, double azimuthDeg) {
  final d = distM / earthR, th = azimuthDeg * _rad, p1 = lat * _rad, l1 = lon * _rad;
  final p2 = asin(sin(p1) * cos(d) + cos(p1) * sin(d) * cos(th));
  final l2 = l1 + atan2(sin(th) * sin(d) * cos(p1), cos(d) - sin(p1) * sin(p2));
  return (p2 / _rad, l2 / _rad);
}

/// Jarak haversine (m).
double distanceBetween((double, double) a, (double, double) b) {
  final dp = (b.$1 - a.$1) * _rad, dl = (b.$2 - a.$2) * _rad;
  final h = pow(sin(dp / 2), 2) + cos(a.$1 * _rad) * cos(b.$1 * _rad) * pow(sin(dl / 2), 2);
  return 2 * earthR * asin(sqrt(h));
}

/// Pusat Subplot 1–4 satu klaster FHM.
List<(double, double)> subplotCenters(double lat, double lon) =>
    [(lat, lon), for (final az in subplotAzimuths) offsetPosition(lat, lon, subplotSpacingM, az)];
