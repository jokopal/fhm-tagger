import 'package:material_ui/material_ui.dart';

import '../core/damage.dart';
import '../l10n/gen/app_localizations.dart';
import '../report/metadata.dart' show methodAttribution;
import 'tree/identity_section.dart' show deathCauseCodes, deathCauseName;
import 'widgets/damage_type_picker.dart' show basisLabel, locationName;
import 'widgets/fields.dart' show fmtNum;

/// Rumus PRD §6 (teks panduan berbahasa Indonesia, seperti laporan).
const _formulas = [
  ('Titik ukur', 'Tinggi < 1,3 m → DRC; tinggi ≥ 1,3 m → DBH (dipilih otomatis dari tinggi).'),
  ('Keliling → diameter', 'd = K ÷ π'),
  ('Multibatang', 'd = √(d1² + … + dn²)'),
  ('LBDS', 'LBDS pohon (cm²) = ¼ × π × d²; produktivitas = jumlah LBDS ÷ luas unit, dalam m²/ha.'),
  ('Klinometer', 'H = D × (tan θa + tan θb) bila θb depresi; H = D × (tan θa − tan θb) bila θb elevasi. Skala %: tan θ = nilai ÷ 100.'),
  ('Koreksi lereng', 'D datar = D miring × cos(sudut lereng)'),
  ('IK titik', 'bobot lokasi × bobot tipe × bobot keparahan; keparahan < 1% → 0, ≥ 1% → 1,0 + 0,1 × ⌊p ÷ 10⌋ (maks. 1,9).'),
  ('IK pohon', 'IK titik terbesar (adaptasi; ITTO menjumlahkan). Maks. 3 titik, catat 3 yang paling parah; kerusakan berjarak ≤ 1 m = 1 titik.'),
  ('Nisbah tajuk hidup', '(tinggi total − TBBC) ÷ tinggi total × 100'),
  ('Lux meter', 'Transparansi = bawah ÷ luar × 100; kerapatan = 100 − transparansi. Jeda kedua bacaan ≤ 60 detik.'),
  ('Densiometer', 'Bukaan = titik terang × 1,04 (24 kotak) atau × 1 (25 kotak); transparansi = bukaan; kerapatan = 100 − bukaan.'),
  ('Diameter tajuk', '2 × rata-rata jari-jari U, T, S, B'),
  ('Skor 1–10', 'w = (maks − min) ÷ 10; naik (LBDS, VCR): ⌊(v − min) ÷ w⌋ + 1; turun (IK): ⌊(maks − v) ÷ w⌋ + 1; maks. 10; w = 0 → 10.'),
  ('Skor produktivitas', 'Satu kelompok: skor kelompok itu; DBH & DRC: (nDRC × sDRC + nDBH × sDBH) ÷ (nDRC + nDBH).'),
  ('Skor total PU', 'sProd + sIK + sVCR (3–30); skor plot = rata-rata skor total PU.'),
  ('Mortalitas', '(mati + hilang) ÷ semua pohon tercatat × 100'),
];

const _methods = [
  (
    'FHM baku (klaster)',
    '1) Berdiri di pusat Subplot 1, buat klaster (GPS diambil). 2) Aplikasi menghitung pusat Subplot 2–4 berjarak 36,6 m pada azimut 360°, 120°, 240°. '
        '3) Batas subplot: tali 7,32 m diputar dari patok pusat. 4) Nomori pohon mulai dari utara searah jarum jam. Hanya pohon di atas diameter minimum yang dihitung.'
  ),
  (
    'Penyesuaian reklamasi',
    '1) Buat blok, impor atau gambar batasnya. 2) Isi jarak a (antar-transek) dan b (antarplot); targetkan intensitas sampling minimal 10 %. '
        '3) Datangi titik rencana, ketuk "Ambil GPS & mulai". 4) Titik di jalan, kolam, atau tebing ditandai non-plot, jangan dipindahkan. 5) Semua tanaman di dalam plot diukur.'
  ),
];

const _crownClasses = [
  ('Nisbah tajuk hidup (%)', '≥ 40', '20 – < 40', '< 20'),
  ('Kerapatan (%)', '≥ 55', '25 – < 55', '< 25'),
  ('Transparansi (%)', '≤ 45', '> 45 – ≤ 70', '> 70'),
  ('Dieback (%)', '≤ 5', '> 5 – ≤ 25', '> 25'),
  ('Diameter tajuk (m)', '≥ 10,1', '2,5 – < 10,1', '< 2,5'),
];

const _vcrRules = [
  '4 = tidak ada nilai 1 dan jumlah nilai 2 ≤ 1',
  '3 = tidak ada nilai 1 dan jumlah nilai 2 ≥ 2',
  '2 = ada nilai 1 tapi tidak semuanya',
  '1 = kelima parameter bernilai 1',
];

const _healthClasses = [
  ('25–30', 'Sangat tinggi (sangat sehat)'),
  ('19–24', 'Tinggi (sehat)'),
  ('13–18', 'Sedang'),
  ('7–12', 'Rendah'),
  ('1–6', 'Sangat rendah'),
];

class GuidePage extends StatelessWidget {
  const GuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final tt = Theme.of(context).textTheme;
    Widget h(String s) => Padding(padding: const EdgeInsets.only(top: 20, bottom: 8), child: Text(s, style: tt.titleMedium));
    Widget table(List<String> header, List<List<String>> rows) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowHeight: 36,
            dataRowMinHeight: 32,
            columns: [for (final c in header) DataColumn(label: Text(c))],
            rows: [
              for (final r in rows) DataRow(cells: [for (final c in r) DataCell(Text(c))]),
            ],
          ),
        );

    return Scaffold(
      appBar: AppBar(title: Text(l.guide)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          h('Metode plot & pembuatan plot'),
          for (final (k, v) in _methods)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text.rich(TextSpan(children: [TextSpan(text: '$k: ', style: const TextStyle(fontWeight: FontWeight.bold)), TextSpan(text: v)])),
            ),
          h('Rumus & aturan hitung'),
          for (final (k, v) in _formulas)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text.rich(TextSpan(children: [TextSpan(text: '$k: ', style: const TextStyle(fontWeight: FontWeight.bold)), TextSpan(text: v)])),
            ),
          h('Lokasi kerusakan'),
          table(['Lokasi', 'Bagian', 'Bobot'], [
            ['0', 'Tanpa kerusakan', '0'],
            for (var i = 1; i <= 9; i++) ['$i', locationName(l, i), fmtNum(locationWeight(i), 1)],
          ]),
          h('Kode tipe kerusakan'),
          Column(children: [
            for (final t in defaultDamageTypes)
              ListTile(
                key: ValueKey('dmg-${t.code}'),
                dense: true,
                leading: Text(t.code, style: tt.titleSmall),
                title: Text(t.name),
                subtitle: Text([
                  'ambang ${t.threshold == null ? '–' : '≥ ${fmtNum(t.threshold)}'}',
                  basisLabel(l, t.basis),
                  'bobot ${fmtNum(t.weight, 1)}',
                  if (t.requiresNote) 'keterangan wajib',
                ].join(' · ')),
              ),
          ]),
          h('Kode penyebab kematian'),
          table(['Kode', 'Penyebab'], [for (final c in deathCauseCodes) [c, deathCauseName(l, c)]]),
          h('Kelas tajuk'),
          table(['Parameter', 'Baik (3)', 'Sedang (2)', 'Jelek (1)'], [for (final (a, b, c, d) in _crownClasses) [a, b, c, d]]),
          const SizedBox(height: 8),
          const Text('Nilai tepat di batas masuk kelas yang lebih baik.'),
          h('VCR'),
          for (final r in _vcrRules) Text('• $r'),
          h('Kelas kesehatan'),
          table(['Skor', 'Kelas'], [for (final (a, b) in _healthClasses) [a, b]]),
          h('Atribusi'),
          const Text(methodAttribution),
          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}
