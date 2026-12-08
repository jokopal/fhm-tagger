import '../data/db.dart';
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

/// Atribusi metode (PRD §12), dipakai di laporan dan halaman Panduan.
const methodAttribution =
    'Metode: Forest Health Monitoring — EMAP, USDA Forest Service & US EPA (1994); FHM Indonesia, ITTO PD 16/95 Rev.2 (F), '
    'SEAMEO BIOTROP (2001); versi praktikum Sekolah Vokasi UGM; diadaptasi untuk tegakan muda lahan reklamasi oleh Grace '
    '(D4 Pengelolaan Hutan, SV UGM).';

String _num(double v) => (v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString()).replaceAll('.', ',');

class Metadata {
  final String appVersion = kAppVersion;
  final ProjectSettings settings;
  final List<String> rules = methodRules;
  final String attributionText = methodAttribution;
  final DateTime generatedAt;
  final String observer;

  /// Tipe kerusakan proyek (bawaan + tambahan), karena bobot & ambangnya menentukan IK.
  final List<DamageTypeRow> damageTypes;
  Metadata(this.settings, this.generatedAt, this.observer, [this.damageTypes = const []]);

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
        for (final t in damageTypes)
          ('Tipe kerusakan ${t.code}',
              '${t.name} · ambang ${t.threshold == null ? '–' : '≥ ${_num(t.threshold!)}'} · basis ${t.basis} · bobot ${_num(t.weight)}'
                  '${t.requiresNote ? ' · keterangan wajib' : ''} · ${t.active ? 'aktif' : 'nonaktif'}'),
        ('Atribusi', attributionText),
      ];
}
