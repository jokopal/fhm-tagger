import '../data/settings.dart';
import '../version.dart';

const methodRules = [
  'Diameter: DBH untuk pohon ≥ 1,3 m, DRC untuk pohon < 1,3 m; kelompok DBH dan DRC dinilai terpisah (tidak digabung).',
  'Multibatang: d gabungan = √(Σd²). LBDS = ¼·π·d².',
  'IK titik = bobot lokasi × bobot tipe × bobot keparahan, dengan gerbang ambang; IK pohon = IK titik TERBESAR (adaptasi; ITTO menjumlahkan). Maks. 3 titik.',
  'Kelas tajuk Baik/Sedang/Jelek: nilai di celah antarkelas masuk kelas lebih buruk; nilai tepat di batas masuk kelas lebih baik.',
  'Skor 1–10 relatif per plot: lebar kelas = (maks − min)/10; nilai tepat di batas kelas mendapat skor lebih tinggi; semua PU sama → 10.',
  'Skor produktivitas = rata-rata skor DBH & DRC berbobot jumlah pohon. Total = produktivitas + kerusakan + tajuk (3–30); kelas dari total dibulatkan setengah ke atas.',
  'Skor absolut memakai tabel kelas periode pertama yang final (baseline beku).',
  'Pohon mati/hilang tidak ikut rata-rata; dihitung dalam mortalitas.',
];

const attribution =
    'Metode FHM: ITTO/SEAMEO-BIOTROP (2001) PD 16/95 Rev.2 (F); panduan lapangan FHM (Grace). Aplikasi: FHM Tagger.';

class Metadata {
  final String appVersion = kAppVersion;
  final ProjectSettings settings;
  final List<String> rules = methodRules;
  final String attributionText = attribution;
  final DateTime generatedAt;
  final String observer;
  Metadata(this.settings, this.generatedAt, this.observer);

  /// Pasangan kunci–nilai untuk tabel metadata.
  List<(String, String)> get entries => [
        ('Versi aplikasi', appVersion),
        ('Dibuat', generatedAt.toIso8601String()),
        ('Pengamat (pembuat laporan)', observer),
        ('Maks. batang per pohon', '${settings.maxStems}'),
        ('Metode tajuk', settings.crownMethod),
        ('Batas jeda lux (detik)', '${settings.luxGapSec}'),
        ('Pengingat cuaca (menit)', '${settings.weatherRemindMin}'),
        for (final (i, r) in rules.indexed) ('Aturan ${i + 1}', r),
        ('Atribusi', attributionText),
      ];
}
