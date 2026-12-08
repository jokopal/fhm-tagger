# FHM Tagger — Rencana 1: Mesin Hitung — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Pustaka Dart murni yang menghitung semua aturan FHM di PRD §6 (diameter, tinggi, IK, VCR, rekap PU, skor relatif & absolut), dibuktikan dengan unit test T1–T22.

**Architecture:** Proyek Flutter `fhm_tagger`. Semua logika hitung ada di `lib/core/` sebagai fungsi murni: tanpa Flutter UI, tanpa database, tanpa I/O. Rencana 2 (input & database) dan Rencana 3 (laporan & ekspor) hanya memanggil fungsi-fungsi ini. Satu file = satu kelompok aturan PRD.

**Tech Stack:** Flutter stable (Dart ≥ 3.5), `flutter_test`. Tidak ada dependensi lain.

**Spec:** `D:\07_APLIKASI_KODE\PROYEK_KODE\FHM_Android\00_SPEC\PRD_FHM_Tagger_20261208.md` (disalin ke `fhm_tagger/docs/PRD.md` di Task 0)

**Rencana lanjutan** (ditulis setelah Rencana 1 selesai):
- Rencana 2: database SQLite (drift), layar Proyek→Periode→Plot→PU→Pohon, klinometer HP, lux, GPS, foto, riwayat. Butuh Android SDK + JDK 17.
- Rencana 3: PDF, XLSX, CSV, SHP, paket .fhmt (ekspor/impor-gabung), peta, panduan.

## Global Constraints

- Root repo: `D:\07_APLIKASI_KODE\PROYEK_KODE\FHM_Android\fhm_tagger`. Nama paket Dart: `fhm_tagger`.
- π memakai `dart:math` `pi`. Tidak boleh menulis 3,14 sendiri (PRD §6.1).
- Satuan:
  - diameter dalam **cm**;
  - LBDS pohon dalam **cm²**, rekap dalam **m²** (÷ 10.000);
  - tinggi, jarak, dan jari-jari tajuk dalam **m**;
  - persen dalam 0–100.
- Toleransi perbandingan batas kelas: `kEps = 1e-9` (PRD §6.6).
- Semua fungsi di `lib/core/` murni (tanpa I/O). Masukan tidak valid → `ArgumentError` dengan pesan berbahasa Indonesia.
- Desimal tampilan (LBDS 4, IK 2, VCR 2) **bukan** urusan mesin hitung. Mesin mengembalikan `double` penuh.
- Commit kecil per task. Pesan commit diakhiri baris `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **Nilai tepat di batas kelas setelah pembulatan float.** Contoh: 0,002 pada w = 0,0002 harus mendapat skor 6, bukan 5. Test: `boundary value gets higher score despite float error` (Task 5).
2. **PU tanpa pohon hidup** (semua mati/hilang): indikatornya `null`, PU itu dilewati saat membuat tabel kelas, skor total PU `null`, dan tidak error. Test: `PU with all trees dead has null indicators` (Task 6) dan `plot skips PU without live trees` (Task 7).
3. **Kelompok DBH atau DRC yang hanya ada di 1 PU** → lebar kelas 0 → skor 10. Test: `single-PU group scores 10` (Task 7).
4. **Masukan fisik mustahil:**
   - lux bawah > luar, atau lux luar ≤ 0;
   - TBBC > tinggi;
   - tinggi ≤ 0;
   - diameter negatif.

   Semua → `ArgumentError`. Test: `rejects impossible inputs` (Task 2, 4).
5. **Semua titik kerusakan di bawah ambang** → IK pohon 0, dan setiap titik ditandai `belowThreshold`. Test: `all points below threshold gives zero` (Task 3).

---

### Task 0: Pasang toolchain & buat proyek

**Files:**
- Create: proyek Flutter `fhm_tagger/` (hasil `flutter create`)
- Create: `fhm_tagger/docs/PRD.md` (salinan PRD), `fhm_tagger/docs/plans/PLAN1.md` (salinan rencana ini)
- Modify: `fhm_tagger/pubspec.yaml` (description), `fhm_tagger/analysis_options.yaml`

**Interfaces:**
- Produces: proyek yang lulus `flutter test` dan `flutter analyze`.

- [ ] **Step 1: Minta izin pengguna**, lalu pasang Flutter SDK stable ke `D:\07_APLIKASI_KODE\tools\flutter`:
  - `git clone https://github.com/flutter/flutter.git -b stable D:\07_APLIKASI_KODE\tools\flutter`
  - tambahkan `D:\07_APLIKASI_KODE\tools\flutter\bin` ke PATH user.
- [ ] **Step 2: Verifikasi**: `flutter --version` → menampilkan channel stable dan Dart ≥ 3.5.
- [ ] **Step 3: Buat proyek**: `flutter create --org id.fhmtagger --platforms android,ios --project-name fhm_tagger D:\07_APLIKASI_KODE\PROYEK_KODE\FHM_Android\fhm_tagger`
- [ ] **Step 4: Rapikan**:
  - hapus `test/widget_test.dart`;
  - salin PRD dan rencana ini ke `docs/`;
  - jalankan `git init` dan `.gitignore` bawaan Flutter.
- [ ] **Step 5: Verifikasi**: `flutter analyze` → "No issues found!"
- [ ] **Step 6: Commit** `chore: buat proyek fhm_tagger + PRD & rencana 1`

---

### Task 1: Diameter & LBDS (PRD §6.1)

**Files:**
- Create: `lib/core/diameter.dart`
- Test: `test/core/diameter_test.dart`

**Interfaces:**
- Produces:
  - `enum MeasurePoint { dbh, drc }`
  - `MeasurePoint measurePointForHeight(double heightM)` — `< 1.3` → `drc`, selain itu `dbh`
  - `double diameterFromCircumference(double circumferenceCm)`
  - `double combinedDiameter(List<double> diametersCm)` — √Σd²; list kosong → ArgumentError
  - `double lbdsCm2(double diameterCm)`
  - `double cm2ToM2(double cm2)`

- [ ] **Step 1: Tulis test yang gagal**

```dart
test('T1 LBDS d=15', () {
  expect(lbdsCm2(15), closeTo(176.7146, 1e-4));
  expect(cm2ToM2(lbdsCm2(15)), closeTo(0.0176715, 1e-7));
});
test('T2 keliling', () => expect(diameterFromCircumference(47.12), closeTo(14.9988, 1e-4)));
test('T3 multibatang', () => expect(combinedDiameter([10, 8]), closeTo(12.8062, 1e-4)));
test('T7 titik ukur', () {
  expect(measurePointForHeight(1.2), MeasurePoint.drc);
  expect(measurePointForHeight(1.3), MeasurePoint.dbh);
});
test('rejects impossible inputs', () {
  expect(() => lbdsCm2(-1), throwsArgumentError);
  expect(() => combinedDiameter([]), throwsArgumentError);
  expect(() => measurePointForHeight(0), throwsArgumentError);
});
```

- [ ] **Step 2: Jalankan** `flutter test test/core/diameter_test.dart` → FAIL (fungsi belum ada)
- [ ] **Step 3: Implementasikan** kelima fungsi di `lib/core/diameter.dart`
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Commit** `feat(core): diameter, DRC/DBH, LBDS`

---

### Task 2: Tinggi pohon (PRD §6.2)

**Files:**
- Create: `lib/core/height.dart`
- Test: `test/core/height_test.dart`

**Interfaces:**
- Produces:
  - `enum AngleUnit { degree, percent }`
  - `double tanOf(double value, AngleUnit unit)` — percent: value/100; degree: tan(rad)
  - `double horizontalDistance(double slopeDistanceM, double slopeDeg)` — × cos
  - `double treeHeight({required double distanceM, required double top, required double bottom, required bool bottomIsDepression, required AngleUnit unit})` — `bottom` selalu bernilai positif; tanda ditentukan oleh `bottomIsDepression`. Hasil ≤ 0 → ArgumentError.

- [ ] **Step 1: Tulis test yang gagal**

```dart
test('T4 persen', () => expect(treeHeight(distanceM: 10, top: 60, bottom: 10, bottomIsDepression: true, unit: AngleUnit.percent), closeTo(7.0, 1e-9)));
test('T5 derajat', () => expect(treeHeight(distanceM: 10, top: 30, bottom: 5, bottomIsDepression: true, unit: AngleUnit.degree), closeTo(6.6484, 1e-4)));
test('elevasi dikurangi', () => expect(treeHeight(distanceM: 10, top: 60, bottom: 10, bottomIsDepression: false, unit: AngleUnit.percent), closeTo(5.0, 1e-9)));
test('T6 koreksi lereng', () => expect(horizontalDistance(10.5, 15), closeTo(10.1422, 1e-4)));
test('rejects impossible inputs', () {
  expect(() => treeHeight(distanceM: 10, top: 10, bottom: 20, bottomIsDepression: false, unit: AngleUnit.percent), throwsArgumentError);
  expect(() => treeHeight(distanceM: 0, top: 10, bottom: 0, bottomIsDepression: true, unit: AngleUnit.percent), throwsArgumentError);
});
```

- [ ] **Step 2: Jalankan** `flutter test test/core/height_test.dart` → FAIL
- [ ] **Step 3: Implementasikan** di `lib/core/height.dart`
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Commit** `feat(core): tinggi pohon klinometer + koreksi lereng`

---

### Task 3: Kerusakan & IK (PRD §6.3)

**Files:**
- Create: `lib/core/damage.dart`
- Test: `test/core/damage_test.dart`

**Interfaces:**
- Produces:
  - `enum SeverityBasis { circumference, roots, crown, branches, foliage, free }`
  - `class DamageType { final String code; final String name; final double? threshold; final SeverityBasis basis; final double weight; final bool requiresNote; const DamageType(...); }`
  - `const List<DamageType> defaultDamageTypes` — **17 baris persis dari tabel PRD §6.3** (01, 02, 03, 04, 05, 06, 07, 11, 12, 13, 20, 21, 22, 23, 24, 25, 31). `threshold: null` untuk "–". `requiresNote: true` hanya untuk 31.
  - `double locationWeight(int location)` — 0→0; 1,2→2.0; 3,4→1.8; 5→1.6; 6→1.2; 7,8,9→1.0; selain 0–9 → ArgumentError
  - `double severityWeight(double percent)` — <1 → 0; selain itu `min(1.9, 1.0 + 0.1 * (percent ~/ 10))`; di luar 0–100 → ArgumentError
  - `class DamagePoint { final int location; final String typeCode; final double severity; }`
  - `class PointResult { final double ik; final bool belowThreshold; }`
  - `PointResult evaluatePoint(DamagePoint p, Map<String, DamageType> types)` — kalau threshold ≠ null dan severity < threshold → `ik 0, belowThreshold true`. Kode tidak dikenal → ArgumentError.
  - `double treeIk(List<DamagePoint> points, Map<String, DamageType> types)` — maksimum `ik`, list kosong → 0; lebih dari 3 titik → ArgumentError
  - `bool isOddPair(int location, String typeCode)` — true kalau tipe daun (24, 25) di lokasi ≠ 8, 9, **atau** tipe batang (01–07) di lokasi 7–9

- [ ] **Step 1: Tulis test yang gagal**

```dart
final t = {for (final d in defaultDamageTypes) d.code: d};
test('tabel bawaan 17 tipe, 07 liana berkayu bobot 1.0', () {
  expect(defaultDamageTypes.length, 17);
  expect(t['07']!.weight, 1.0);
  expect(t['07']!.threshold, 20);
  expect(t['05']!.threshold, isNull);
});
test('T13', () => expect(evaluatePoint(const DamagePoint(location: 3, typeCode: '03', severity: 35), t).ik, closeTo(3.51, 1e-9)));
test('T14 IK pohon = maks', () => expect(treeIk(const [DamagePoint(location: 3, typeCode: '03', severity: 35), DamagePoint(location: 9, typeCode: '24', severity: 40)], t), closeTo(3.51, 1e-9)));
test('T15 di bawah ambang', () {
  final r = evaluatePoint(const DamagePoint(location: 3, typeCode: '01', severity: 15), t);
  expect(r.ik, 0); expect(r.belowThreshold, isTrue);
});
test('T16 tanpa ambang', () => expect(evaluatePoint(const DamagePoint(location: 3, typeCode: '05', severity: 5), t).ik, closeTo(1.8 * 2.0 * 1.0, 1e-9)));
test('T17 + tabel keparahan', () {
  expect(severityWeight(0.5), 0); expect(severityWeight(9.5), 1.0);
  expect(severityWeight(10), 1.1); expect(severityWeight(95), 1.9); expect(severityWeight(100), 1.9);
});
test('lokasi 0 = tidak rusak', () => expect(treeIk(const [DamagePoint(location: 0, typeCode: '31', severity: 0)], t), 0));
test('all points below threshold gives zero', () => expect(treeIk(const [DamagePoint(location: 3, typeCode: '01', severity: 10), DamagePoint(location: 9, typeCode: '24', severity: 20)], t), 0));
test('pasangan janggal', () { expect(isOddPair(3, '24'), isTrue); expect(isOddPair(9, '24'), isFalse); });
```

- [ ] **Step 2: Jalankan** `flutter test test/core/damage_test.dart` → FAIL
- [ ] **Step 3: Implementasikan** di `lib/core/damage.dart`. Nama tipe, basis, dan bobot disalin persis dari tabel PRD §6.3.
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Commit** `feat(core): kode kerusakan, gerbang ambang, IK maks`

---

### Task 4: Tajuk & VCR (PRD §6.4)

**Files:**
- Create: `lib/core/crown.dart`
- Test: `test/core/crown_test.dart`

**Interfaces:**
- Produces:
  - `double liveCrownRatio(double heightM, double crownBaseM)` — (H − TBBC)/H × 100. TBBC < 0 atau TBBC > H atau H ≤ 0 → ArgumentError
  - `class CanopyLight { final double transparency; final double density; }`
  - `CanopyLight fromLux(double outside, double under)` — outside ≤ 0, under < 0, atau under > outside → ArgumentError
  - `CanopyLight fromDensiometer(int brightSpots, {bool grid25 = false})` — opening = spots × (grid25 ? 1 : 1.04); hasil di atas 100 → ArgumentError
  - `bool luxGapTooLong(DateTime a, DateTime b, {Duration max = const Duration(seconds: 60)})`
  - `double crownDiameter(List<double> radiiNesw)` — tepat 4 nilai ≥ 0, kalau tidak → ArgumentError; hasil 2 × rata-rata
  - `enum CrownParam { liveCrownRatio, density, transparency, dieback, diameter }`
  - `int crownClass(CrownParam p, double v)` — tabel kelas PRD §6.4 persis, dengan `kEps`
  - `int vcr(List<int> classes)` — tepat 5 nilai 1–3

- [ ] **Step 1: Tulis test yang gagal**

```dart
test('T8', () { expect(liveCrownRatio(7, 2), closeTo(71.4286, 1e-4)); expect(crownClass(CrownParam.liveCrownRatio, 71.43), 3); });
test('T9', () { final c = fromLux(50000, 15000); expect(c.transparency, closeTo(30, 1e-9)); expect(c.density, closeTo(70, 1e-9)); });
test('T10 batas', () {
  expect(crownClass(CrownParam.liveCrownRatio, 40), 3);
  expect(crownClass(CrownParam.liveCrownRatio, 39.99), 2);
  expect(crownClass(CrownParam.liveCrownRatio, 19.99), 1);
  expect(crownClass(CrownParam.density, 55), 3);
  expect(crownClass(CrownParam.transparency, 45), 3);
  expect(crownClass(CrownParam.transparency, 70), 2);
  expect(crownClass(CrownParam.transparency, 70.01), 1);
  expect(crownClass(CrownParam.dieback, 5), 3);
  expect(crownClass(CrownParam.dieback, 25), 2);
  expect(crownClass(CrownParam.dieback, 30), 1);
  expect(crownClass(CrownParam.diameter, 10.1), 3);
  expect(crownClass(CrownParam.diameter, 2.5), 2);
  expect(crownClass(CrownParam.diameter, 2.49), 1);
});
test('T11', () { expect(crownDiameter([1.2, 1.0, 1.4, 0.8]), closeTo(2.2, 1e-9)); expect(crownClass(CrownParam.diameter, 2.2), 1); });
test('T12 VCR', () {
  expect(vcr([3, 3, 3, 3, 1]), 2); expect(vcr([3, 2, 3, 3, 3]), 4);
  expect(vcr([2, 2, 3, 3, 3]), 3); expect(vcr([2, 2, 2, 2, 2]), 3); expect(vcr([1, 1, 1, 1, 1]), 1);
});
test('densiometer', () => expect(fromDensiometer(40).transparency, closeTo(41.6, 1e-9)));
test('jeda lux', () => expect(luxGapTooLong(DateTime(2026, 1, 1, 8), DateTime(2026, 1, 1, 8, 1, 1)), isTrue));
test('rejects impossible inputs', () {
  expect(() => fromLux(100, 150), throwsArgumentError);
  expect(() => fromLux(0, 0), throwsArgumentError);
  expect(() => liveCrownRatio(5, 6), throwsArgumentError);
  expect(() => crownDiameter([1, 2, 3]), throwsArgumentError);
  expect(() => vcr([3, 3, 3, 3]), throwsArgumentError);
});
```

- [ ] **Step 2: Jalankan** `flutter test test/core/crown_test.dart` → FAIL
- [ ] **Step 3: Implementasikan** di `lib/core/crown.dart`. Untuk transparansi dan dieback (makin kecil makin baik), batas Baik dan Sedang memakai `≤`.
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Commit** `feat(core): parameter tajuk, kelas, VCR`

---

### Task 5: Tabel kelas & skor (PRD §6.6 bagian umum)

**Files:**
- Create: `lib/core/scoring.dart`
- Test: `test/core/scoring_test.dart`

**Interfaces:**
- Produces:
  - `const double kEps = 1e-9;`
  - `class ClassTable { final double min, max; final bool ascending; double get width; int score(double v); factory ClassTable.fromValues(Iterable<double> values, {required bool ascending}); }`
    - `values` kosong → ArgumentError.
    - `score`: lebar 0 → 10. Kalau tidak, ascending: `((v - min) / width + kEps).floor() + 1`; descending: `((max - v) / width + kEps).floor() + 1`. Hasil di-clamp ke 1..10. Clamp ini juga menangani skor absolut dengan nilai di luar rentang baseline.
  - `double productivityScore({int nDbh = 0, int? sDbh, int nDrc = 0, int? sDrc})` — rata-rata berbobot; tanpa kelompok → ArgumentError
  - `int roundHalfUp(double v)` — `(v + 0.5).floor()`
  - `enum HealthClass { sangatRendah, rendah, sedang, tinggi, sangatTinggi }`
  - `HealthClass healthClass(double total)` — pakai `roundHalfUp`; ≤6, ≤12, ≤18, ≤24, selain itu sangatTinggi
  - `String indicatorLabel(int score)` — 10–9 "Sangat sehat", 8–7 "Sehat", 6–5 "Kurang sehat", 4–3 "Sakit", 2–1 "Sangat sakit"
  - `enum Indicator { productivity, damage, crown }`
  - `List<Indicator> weakest(Map<Indicator, double> scores)` — semua indikator yang sama-sama terendah

- [ ] **Step 1: Tulis test yang gagal**

```dart
test('T18 naik', () {
  final c = ClassTable.fromValues([0.001, 0.002, 0.003], ascending: true);
  expect([c.score(0.001), c.score(0.002), c.score(0.003)], [1, 6, 10]);
});
test('boundary value gets higher score despite float error', () {
  final c = ClassTable.fromValues([0.1, 0.7], ascending: true); // w = 0.06
  expect(c.score(0.1 + 0.06 * 3), 4);
});
test('T19 turun', () {
  final c = ClassTable.fromValues([0, 1, 2], ascending: false);
  expect([c.score(0), c.score(1), c.score(2)], [10, 6, 1]);
});
test('T20 lebar 0', () => expect(ClassTable.fromValues([5, 5], ascending: true).score(5), 10));
test('clamp di luar rentang', () {
  final c = ClassTable.fromValues([1, 2], ascending: true);
  expect(c.score(0), 1); expect(c.score(9), 10);
});
test('T21', () => expect(productivityScore(nDrc: 6, sDrc: 8, nDbh: 4, sDbh: 5), closeTo(6.8, 1e-9)));
test('T22', () {
  expect(healthClass(18.5), HealthClass.tinggi);
  expect(healthClass(18.4), HealthClass.sedang);
  expect(healthClass(3), HealthClass.sangatRendah);
});
test('label & terlemah', () {
  expect(indicatorLabel(7), 'Sehat');
  expect(weakest({Indicator.productivity: 4, Indicator.damage: 4, Indicator.crown: 9}), [Indicator.productivity, Indicator.damage]);
});
```

- [ ] **Step 2: Jalankan** `flutter test test/core/scoring_test.dart` → FAIL
- [ ] **Step 3: Implementasikan** di `lib/core/scoring.dart`
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Commit** `feat(core): tabel 10 kelas, skor, kelas kesehatan`

---

### Task 6: Rekap PU (PRD §6.5)

**Files:**
- Create: `lib/core/pu_summary.dart`
- Test: `test/core/pu_summary_test.dart`

**Interfaces:**
- Consumes: `MeasurePoint` (Task 1)
- Produces:
  - `enum TreeStatus { alive, dead, missing }`
  - `class TreeResult { final TreeStatus status; final MeasurePoint? point; final double? lbdsM2; final double? ik; final int? vcr; final String? deathCause; }`
    - pohon hidup wajib punya `point`, `lbdsM2`, `ik`, dan `vcr`;
    - pohon mati/hilang wajib punya `deathCause`;
    - selain itu → ArgumentError saat dibuat.
  - `class PuSummary { final double? lbdsDbh, lbdsDrc, ik, vcr; final int nDbh, nDrc, nDead, nTotal; double get mortalityPct; Map<String, int> deathCauses; }`
  - `PuSummary summarizePu(List<TreeResult> trees)`

- [ ] **Step 1: Tulis test yang gagal**

```dart
TreeResult alive(MeasurePoint p, double l, double ik, int v) => TreeResult(status: TreeStatus.alive, point: p, lbdsM2: l, ik: ik, vcr: v);
test('DBH dan DRC tidak digabung', () {
  final s = summarizePu([alive(MeasurePoint.drc, 0.002, 1, 3), alive(MeasurePoint.drc, 0.004, 0, 4), alive(MeasurePoint.dbh, 0.010, 2, 2)]);
  expect(s.lbdsDrc, closeTo(0.003, 1e-12)); expect(s.lbdsDbh, closeTo(0.010, 1e-12));
  expect(s.nDrc, 2); expect(s.nDbh, 1);
  expect(s.ik, closeTo(1.0, 1e-12)); expect(s.vcr, closeTo(3.0, 1e-12));
});
test('T23 pohon mati', () {
  final s = summarizePu([alive(MeasurePoint.dbh, 0.01, 0, 4), TreeResult(status: TreeStatus.dead, deathCause: '600')]);
  expect(s.lbdsDbh, 0.01); expect(s.mortalityPct, 50); expect(s.deathCauses, {'600': 1});
});
test('PU with all trees dead has null indicators', () {
  final s = summarizePu([TreeResult(status: TreeStatus.missing, deathCause: '800')]);
  expect(s.ik, isNull); expect(s.vcr, isNull); expect(s.lbdsDbh, isNull); expect(s.mortalityPct, 100);
});
test('mati tanpa kode penyebab ditolak', () => expect(() => TreeResult(status: TreeStatus.dead), throwsArgumentError));
```

- [ ] **Step 2: Jalankan** `flutter test test/core/pu_summary_test.dart` → FAIL
- [ ] **Step 3: Implementasikan** di `lib/core/pu_summary.dart`. Konstruktor `TreeResult` tidak `const` karena berisi validasi.
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Commit** `feat(core): rekap PU, DBH/DRC terpisah, mortalitas`

---

### Task 7: Skor plot relatif & absolut (PRD §6.6–6.7)

**Files:**
- Create: `lib/core/plot_scoring.dart`
- Test: `test/core/plot_scoring_test.dart`

**Interfaces:**
- Consumes:
  - `ClassTable`, `productivityScore`, `healthClass`, `weakest`, `Indicator` (Task 5)
  - `PuSummary` (Task 6)
- Produces:
  - `class PlotBaseline { final ClassTable? dbh, drc, ik, vcr; }` — hasil yang dibekukan dari periode pertama
  - `class PuScore { final double? sDbh, sDrc; final double? sProd; final int? sIk, sVcr; final double? total; final HealthClass? cls; final List<Indicator> weakest; }`
  - `class PlotScore { final Map<String, PuScore> pus; final double? plotTotal; final HealthClass? plotClass; final PlotBaseline tables; }`
  - `PlotScore scorePlot(Map<String, PuSummary> pus, {PlotBaseline? baseline})`
    - tanpa `baseline` → skor relatif. Tabel dibuat dari nilai non-null PU di plot ini, dan dikembalikan lewat `tables` (inilah calon baseline).
    - dengan `baseline` → skor absolut memakai tabel baseline. Kalau kelompok tertentu kosong di baseline, dibuat dari data saat ini.
    - PU tanpa pohon hidup → `total null` dan tidak ikut rata-rata plot.
    - `plotTotal` = rata-rata `total` non-null.

- [ ] **Step 1: Tulis test yang gagal**

```dart
PuSummary pu({double? dbh, double? drc, int nDbh = 0, int nDrc = 0, double? ik, double? vcr}) => PuSummary.forTest(lbdsDbh: dbh, lbdsDrc: drc, nDbh: nDbh, nDrc: nDrc, ik: ik, vcr: vcr);
test('skor relatif 3 PU', () {
  final r = scorePlot({
    'A': pu(drc: 0.001, nDrc: 5, ik: 2, vcr: 2),
    'B': pu(drc: 0.002, nDrc: 5, ik: 1, vcr: 3),
    'C': pu(drc: 0.003, nDrc: 5, ik: 0, vcr: 4),
  });
  expect(r.pus['C']!.total, 30); expect(r.pus['A']!.total, 3);
  expect(r.pus['B']!.total, 18); expect(r.plotTotal, 17);
  expect(r.plotClass, HealthClass.sedang);
});
test('single-PU group scores 10', () {
  final r = scorePlot({'A': pu(drc: 0.002, nDrc: 3, dbh: 0.01, nDbh: 1, ik: 0, vcr: 4), 'B': pu(drc: 0.001, nDrc: 4, ik: 1, vcr: 3)});
  expect(r.pus['A']!.sDbh, 10);
  expect(r.pus['A']!.sProd, closeTo((3 * 10 + 1 * 10) / 4, 1e-9));
});
test('plot skips PU without live trees', () {
  final r = scorePlot({'A': pu(drc: 0.001, nDrc: 2, ik: 0, vcr: 4), 'X': pu()});
  expect(r.pus['X']!.total, isNull); expect(r.plotTotal, 30);
});
test('skor absolut memakai baseline beku', () {
  final base = scorePlot({'A': pu(drc: 0.001, nDrc: 5, ik: 2, vcr: 2), 'B': pu(drc: 0.003, nDrc: 5, ik: 0, vcr: 4)}).tables;
  final now = scorePlot({'A': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2), 'B': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2)}, baseline: base);
  expect(now.pus['A']!.sDrc, 6);
  final rel = scorePlot({'A': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2), 'B': pu(drc: 0.002, nDrc: 5, ik: 2, vcr: 2)});
  expect(rel.pus['A']!.sDrc, 10);
});
```

- [ ] **Step 2: Jalankan** `flutter test test/core/plot_scoring_test.dart` → FAIL
- [ ] **Step 3: Implementasikan** di `lib/core/plot_scoring.dart`, dan tambahkan `@visibleForTesting factory PuSummary.forTest(...)` ke `pu_summary.dart`. `sProd` = `productivityScore` dari kelompok yang ada di PU itu.
- [ ] **Step 4: Jalankan lagi** → PASS
- [ ] **Step 5: Jalankan semua test**: `flutter test` → semua PASS; `flutter analyze` → No issues
- [ ] **Step 6: Commit** `feat(core): skor plot relatif & absolut (baseline)`

---

## Self-review

- **Cakupan PRD:** §6.1→T1, §6.2→T2, §6.3→T3, §6.4→T4, §6.5→T6, §6.6→T5+T7, §6.7→T7.
  - T24 dan T25 (data tetap ada saat HP mati, ekspor SHP) masuk Rencana 2 dan 3.
  - Riwayat perubahan, impor-gabung, dan peta juga ada di Rencana 2 dan 3.
- **Konsistensi nama:** `MeasurePoint`, `ClassTable`, `PuSummary`, `HealthClass`, `Indicator` sama di Task 1–7.
- **Perhitungan test Task 7:**
  - C: drc 0,003 → 10; ik 0 → 10; vcr 4 → 10; total 30.
  - A: 1 + 1 + 1 = 3.
  - B: drc 0,002 → 6; ik 1 → 6; vcr 3 → 6; total 18.
  - Plot: rata-rata (30 + 3 + 18) ÷ 3 = 17 → Sedang.
