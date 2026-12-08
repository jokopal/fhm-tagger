/// Sumber posisi; null = tidak tersedia (izin ditolak, GPS mati, timeout).
abstract class LocationSource {
  Future<({double lat, double lon, double accuracyM})?> current();
}
