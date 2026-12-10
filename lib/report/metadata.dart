import '../data/db.dart';
import '../data/settings.dart';
import '../version.dart';

/// Aturan hitung yang berlaku untuk satu metode plot.
List<String> methodRules(ProjectSettings s) => [
      s.isFhm
          ? 'Plot: klaster 4 subplot r 7,32 m; Subplot 2–4 berjarak 36,6 m dari Subplot 1 (azimut 360°, 120°, 240°). Unit skoring: klaster; pembanding: semua klaster dalam periode.'
          : 'Plot: lingkaran tunggal pada transek (a × b) dengan awal acak; IS ≥ 10 % (SE.1/MENLHK/SETJEN/KUM.1/1/2024). Unit skoring: plot; pembanding: semua plot dalam blok.',
      s.isFhm
          ? 'Diameter: DBH (1,3 m); pohon di bawah diameter minimum tidak dihitung.'
          : 'Diameter: DBH (1,3 m) atau DRC (pangkal), otomatis dari tinggi 1,3 m atau dipilih per tanaman; kedua kelompok dinilai terpisah.',
      'Multibatang: d gabungan = √(Σd²). LBDS pohon = ¼·π·d². Produktivitas = jumlah LBDS ÷ luas unit (m²/ha).',
      'IK titik = bobot lokasi × bobot tipe × bobot keparahan, dengan gerbang ambang; IK pohon = IK titik TERBESAR (adaptasi; ITTO menjumlahkan). Maks. 3 titik.',
      'Kelas tajuk Baik/Sedang/Jelek: nilai di celah antarkelas masuk kelas lebih buruk; nilai tepat di batas masuk kelas lebih baik.',
      'Skor 1–10 relatif: lebar kelas = (maks − min)/10; nilai tepat di batas kelas mendapat skor lebih tinggi; semua unit sama → 10.',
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
  List<String> get rules => methodRules(settings);
  final String attributionText = methodAttribution;
  final DateTime generatedAt;
  final String observer;

  /// Tipe kerusakan proyek (bawaan + tambahan), karena bobot & ambangnya menentukan IK.
  final List<DamageTypeRow> damageTypes;
  /// Baris khusus blok (jarak transek, intensitas sampling, non-plot).
  final List<(String, String)> blocks;
  Metadata(this.settings, this.generatedAt, this.observer, [this.damageTypes = const [], this.blocks = const []]);

  /// Pasangan kunci–nilai untuk tabel metadata.
  List<(String, String)> get entries => [
        ('Versi aplikasi', appVersion),
        ('Dibuat', generatedAt.toIso8601String()),
        ('Pengamat (pembuat laporan)', observer),
        ('Metode plot', settings.isFhm ? 'FHM baku (klaster)' : 'FHM penyesuaian reklamasi'),
        ('Jari-jari unit (m)', _num(settings.radiusM)),
        ('Luas pembagi LBDS (m²)', _num(double.parse((settings.unitAreaM2 * (settings.isFhm ? 4 : 1)).toStringAsFixed(1)))),
        ('Diameter minimum (cm)', _num(settings.minDiameterCm)),
        ...blocks,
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
