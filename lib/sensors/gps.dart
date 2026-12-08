import 'package:geolocator/geolocator.dart';

/// Sumber posisi; null = tidak tersedia (izin ditolak, GPS mati, timeout).
abstract class LocationSource {
  Future<({double lat, double lon, double accuracyM})?> current();
}

class GeolocatorSource implements LocationSource {
  @override
  Future<({double lat, double lon, double accuracyM})?> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return null;
      var p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
      if (p == LocationPermission.denied || p == LocationPermission.deniedForever) return null;
      final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(accuracy: LocationAccuracy.best, timeLimit: Duration(seconds: 20)));
      return (lat: pos.latitude, lon: pos.longitude, accuracyM: pos.accuracy);
    } catch (_) {
      return null;
    }
  }
}
