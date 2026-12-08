# FHM Tagger — Rencana 2: Database & Layar Isian — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** APK Android yang bisa dipakai di lapangan untuk mengisi data Proyek → Periode → Plot → PU → Pohon secara offline. Setiap kolom langsung tersimpan, perubahan tercatat di riwayat, dan skor plot langsung bisa dihitung memakai mesin hitung Rencana 1.

**Architecture:**
- Data disimpan di SQLite lewat drift (`lib/data/`). Satu kelas `Repo` adalah satu-satunya pintu tulis: autosave per kolom, riwayat perubahan, cek pengamat, dan kunci pengaturan.
- `lib/data/evaluate.dart` mengubah baris DB menjadi masukan `lib/core/` (Rencana 1).
- UI memakai widget Flutter biasa: `StreamBuilder` membaca stream drift, tanpa library state management.
- Matematika sensor (`lib/sensors/`) berupa fungsi murni yang bisa diuji.

**Tech Stack:** Flutter 3.50 / Dart 3.14, drift + drift_flutter + build_runner, uuid, path_provider, geolocator, sensors_plus, light (Android), camera, image_picker, flutter_localizations + gen-l10n.

**Spec:** `docs/PRD.md` (§3, §5, §6, §7; T24). Mesin hitung: `lib/core/*` (Rencana 1, sudah di `master`).

## Global Constraints

- Android `minSdkVersion 24`. Aplikasi harus bisa jalan tanpa internet sama sekali.
- Semua teks UI diambil dari `lib/l10n/app_id.arb` (Bahasa Indonesia). Tidak ada string UI yang ditulis langsung di kode (PRD §3).
- Semua id baris berupa UUID v4 (PRD §5).
- Setiap perubahan nilai dari UI lewat `Repo.setField`, yang langsung menulis ke DB dan mencatat `change_log`. Tidak ada tombol simpan yang menahan data (PRD §7, T24).
- Edit hanya boleh oleh pengamat yang membuat baris. Pengamat dicek dari `observer` di baris dibanding nama profil (PRD §5).
- Pengaturan proyek terkunci begitu pohon pertama dibuat (PRD §5).
- Nilai bawaan pengaturan:
  - `maxStems 10`
  - `luxGapSec 60`
  - `weatherRemindMin 30`
  - `crownMethod 'lux'`
- Preset jenis tanaman `reklamasi_nikel`: sengon laut, sengon buto, johar, bitti, mahoni, jambu mete, kayu putih, salam.
- Kode penyebab kematian: 001, 100, 200, 300, 400, 500, 600, 700, 800, 999 (999 wajib keterangan).
- Commit kecil per task. Pesan commit diakhiri `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`.
- Kerja di branch `feat/plan2-data-isian`. Test: `flutter test`. Pemeriksaan statis: `flutter analyze`.

## Review Focus

1. **Aplikasi dimatikan paksa di tengah isian** → semua kolom yang sudah diketik tetap ada. Test: `field survives db reopen` (Task 3).
2. **Pengamat lain mencoba mengedit** → ditolak dengan pesan, dan DB tidak berubah. Test: `other observer cannot edit` (Task 3).
3. **Pengaturan proyek diubah setelah pohon pertama ada** → ditolak. Test: `settings locked after first tree` (Task 2).
4. **GPS mati atau izin ditolak** → PU tetap tersimpan tanpa koordinat, ada peringatan, tidak crash. Test: `pu saves without gps when location fails` (Task 7).
5. **Tinggi diubah dari < 1,3 ke ≥ 1,3 m** → titik ukur pindah dari DRC ke DBH, angka diameter tetap ada, dan LBDS masuk kelompok baru. Test: `height change switches measure point` (Task 4).

---

### Task 0: Toolchain Android

**Files:** `android/app/build.gradle(.kts)` (minSdk)

- [ ] **Step 1:** Setelah **izin pengguna**, pasang JDK 17: `winget install Microsoft.OpenJDK.17`.
- [ ] **Step 2:** Unduh Android commandline-tools ke `D:\07_APLIKASI_KODE\tools\android-sdk\cmdline-tools\latest`, lalu jalankan `sdkmanager "platform-tools" "platforms;android-35" "build-tools;35.0.0"`.
- [ ] **Step 3:** Jalankan `flutter config --android-sdk D:\07_APLIKASI_KODE\tools\android-sdk`, lalu `flutter doctor --android-licenses` (jawab y).
- [ ] **Step 4:** Ubah `minSdk = 24` di `android/app/build.gradle.kts`.
- [ ] **Step 5:** Verifikasi `flutter build apk --debug` → ada `build/app/outputs/flutter-apk/app-debug.apk`.
- [ ] **Step 6:** Commit `chore: toolchain android, minSdk 24`.

---

### Task 1: Skema database

**Files:**
- Create: `lib/data/db.dart` (+ hasil generate `db.g.dart`)
- Test: `test/data/db_test.dart`
- Modify: `pubspec.yaml` (`flutter pub add drift drift_flutter uuid path_provider`, `flutter pub add dev:drift_dev dev:build_runner`)

**Interfaces:**
- Produces: `class AppDb extends _$AppDb` dengan `AppDb(QueryExecutor e)`, `AppDb.open()` (memakai `driftDatabase(name: 'fhm_tagger')`), dan `schemaVersion 1`. Tabel dan kolom (nama Dart camelCase; drift membuat nama SQL snake_case):

| Tabel | Kolom (wajib, `?` = boleh null) |
|---|---|
| `Projects` | id, name, institution?, logoPath?, settingsJson, locked (bool, default false), createdAt |
| `Species` | id, projectId, name, active (default true) |
| `DamageTypes` | id, projectId, code, name, threshold? (real), basis (text = nama enum `SeverityBasis`), weight, requiresNote, active |
| `Periods` | id, projectId, name, createdAt |
| `Plots` | id, periodId, code, plantingYear?, dominantSpecies?, areaHa?, refLat?, refLon?, slopeDeg?, note? |
| `Pus` | id, plotId, code, lat?, lon?, accuracyM?, slopeDeg?, startedAt, observer, finished (default false) |
| `WeatherLogs` | id, puId, at, condition ('cerah' \| 'berawan' \| 'mendung') |
| `Measurements` | id, puId, tagNo, speciesId?, speciesOther?, distanceM?, azimuthDeg?, status ('alive' \| 'dead' \| 'missing'), deathCause?, heightM?, crownBaseM?, heightMethod?, diameterMode ('diameter' \| 'circumference'), luxOutside?, luxUnder?, luxOutsideAt?, luxUnderAt?, luxSource?, densioSpots?, densioGrid25 (default false), dieback?, rN?, rE?, rS?, rW?, photoPath?, note?, doubtful (default false), observer, updatedAt |
| `Stems` | id, measurementId, idx, value (sesuai `diameterMode`, cm) |
| `DamagePoints` | id, measurementId, idx (0–2), location, typeCode, severity, note?, photoPath? |
| `Baselines` | id, projectId, plotCode, periodId, json |
| `ChangeLog` | id, at, observer, tableName, rowId, columnName, oldValue?, newValue? |

- [ ] **Step 1: Test gagal** `test/data/db_test.dart`: `creates all tables in memory`. Buka `AppDb(NativeDatabase.memory())`, sisipkan satu baris di setiap tabel dengan kolom wajib, lalu `expect` jumlah baris tiap tabel = 1.
- [ ] **Step 2:** `flutter test test/data/db_test.dart` → FAIL (AppDb tidak ada)
- [ ] **Step 3:** Tulis tabel, lalu `dart run build_runner build --delete-conflicting-outputs`
- [ ] **Step 4:** Test → PASS
- [ ] **Step 5:** Commit `feat(data): skema drift`

---

### Task 2: Repo — hierarki, preset, kunci pengaturan

**Files:**
- Create: `lib/data/repo.dart`, `lib/data/settings.dart`
- Test: `test/data/repo_test.dart`

**Interfaces:**
- Consumes: `AppDb` (Task 1), `defaultDamageTypes`, `SeverityBasis` (core/damage.dart)
- Produces:
  - `class ProjectSettings { final int maxStems; final int luxGapSec; final int weatherRemindMin; final String crownMethod; const ProjectSettings({this.maxStems = 10, this.luxGapSec = 60, this.weatherRemindMin = 30, this.crownMethod = 'lux'}); String toJson(); factory ProjectSettings.fromJson(String s); }`
  - `class Repo { Repo(this.db, {required String Function() observer, DateTime Function()? now}); }` dengan metode:
    - `Future<String> createProject({required String name, String? institution, String preset = 'none'})` — mengisi 17 `DamageTypes` dari `defaultDamageTypes`, plus jenis tanaman preset bila `preset == 'reklamasi_nikel'`
    - `Future<void> updateSettings(String projectId, ProjectSettings s)` — `StateError('Pengaturan terkunci')` bila `locked`
    - `Future<String> createPeriod(String projectId, String name)`
    - `Future<String> createPlot(String periodId, String code)`
    - `Future<String> createPu(String plotId, String code, {double? lat, double? lon, double? accuracyM})` — `observer` diisi dari profil
    - `Future<void> addWeather(String puId, String condition)`
    - `Future<String> createMeasurement(String puId, String tagNo)` — set `locked = true` di proyek. Tag ganda di PU yang sama → `StateError`
    - `Future<Map<String, DamageType>> damageTypesOf(String projectId)` — hanya yang aktif, dikonversi ke `core.DamageType`

- [ ] **Step 1: Test gagal:**
  - `createProject seeds 17 damage types and preset species` (`damageTypesOf` → length 17, `['07'].weight == 1.0`; Species = 8 nama preset)
  - `settings locked after first tree` (updateSettings OK → createPeriod/Plot/Pu/Measurement → updateSettings throws StateError)
  - `duplicate tag in same PU rejected`
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan
- [ ] **Step 4:** Jalankan → PASS
- [ ] **Step 5:** Commit `feat(data): repo hierarki + preset + kunci pengaturan`

---

### Task 3: Autosave, riwayat, hak edit

**Files:**
- Modify: `lib/data/repo.dart`
- Test: `test/data/autosave_test.dart`

**Interfaces:**
- Produces:
  - `Future<void> setField(String table, String rowId, String column, Object? value)`
    - `table` ∈ {'plots', 'pus', 'measurements', 'stems', 'damage_points'};
    - `column` harus ada di daftar izin per tabel (semua kolom selain id/kunci asing/observer/updatedAt). Selain itu → `ArgumentError`;
    - mencari `observer` pemilik baris (stems dan damage_points lewat measurement induk; plots lewat PU pertama, atau bebas kalau belum ada PU). Kalau observer ≠ profil → `StateError('Hanya <observer> yang boleh mengubah data ini')`;
    - menulis nilai, mencatat `ChangeLog` (nilai lama → baru sebagai teks), dan memperbarui `updatedAt`.
  - `Future<String> addStem(String measurementId, double value)` — lebih dari `maxStems` → `StateError`
  - `Future<String> addDamagePoint(String measurementId, {required int location, required String typeCode, required double severity})` — lebih dari 3 titik → `StateError`
  - `Future<void> deleteRow(String table, String rowId)` — cek hak edit, dicatat di ChangeLog dengan `newValue null`

- [ ] **Step 1: Test gagal:**
  - `setField writes value and change log` (old null → new '12.5')
  - `field survives db reopen`: pakai `NativeDatabase(File(tmp))` → setField → `db.close()` → buka lagi → nilai ada
  - `other observer cannot edit` (Repo kedua dengan observer 'B' → StateError, nilai tidak berubah)
  - `unknown column rejected`
  - `stem and damage limits`
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan. Penulisan generik memakai `db.customUpdate` dengan nama kolom dari daftar izin. Jangan pernah memasukkan string dari luar daftar ke SQL.
- [ ] **Step 4:** Jalankan → PASS
- [ ] **Step 5:** Commit `feat(data): autosave per kolom, riwayat, hak edit`

---

### Task 4: Evaluasi pohon & skor plot dari DB

**Files:**
- Create: `lib/data/evaluate.dart`
- Modify: `lib/core/plot_scoring.dart` (serialisasi baseline), `lib/data/repo.dart`
- Test: `test/data/evaluate_test.dart`, `test/data/plot_service_test.dart`

**Interfaces:**
- Consumes: semua `lib/core/*`, `ProjectSettings`
- Produces:
  - `class TreeEval { final TreeResult? result; final List<String> missing; final List<String> warnings; final MeasurePoint? point; final double? diameterCm, lbdsCm2, ik, lcr, transparency, density, crownDiameter; final List<int>? crownClasses; final int? vcr; final List<PointResult> points; }`
  - `TreeEval evaluateMeasurement(Measurement m, List<Stem> stems, List<DamagePointRow> pts, Map<String, DamageType> types, ProjectSettings s)`. Aturannya:
    - `missing` berisi nama kolom wajib yang kosong (kunci l10n). Pohon hidup wajib: heightM, crownBaseM, minimal 1 stem, dieback, rN/rE/rS/rW, dan lux luar+bawah (atau densioSpots kalau crownMethod 'densiometer'). Pohon mati wajib: deathCause.
    - `result` null kalau `missing` tidak kosong.
    - Diameter per stem: mode keliling → `diameterFromCircumference`; banyak stem → `combinedDiameter`.
    - `warnings` (kunci l10n): `belowThreshold` per titik; `oddPair`; `luxGap` (jeda > luxGapSec); `photoNeeded` (|severity − threshold| ≤ 5 atau doubtful, dan photoPath kosong); `note31` (tipe yang requiresNote tanpa note); `note999`.
    - `ArgumentError` dari core (misal lux bawah > luar) ditangkap dan dimasukkan ke `warnings` sebagai kesalahan. Dalam kasus itu `result` null.
  - Di `plot_scoring.dart`: `String baselineToJson(PlotBaseline b)` dan `PlotBaseline baselineFromJson(String s)`. Setiap tabel disimpan sebagai {min, max, ascending} atau null.
  - Di Repo:
    - `Future<PlotScore> scorePlotOf(String plotId, {bool absolute = false})` — ambil semua PU plot, evaluasi pohon, `summarizePu`, lalu `scorePlot`. Kalau `absolute`, baseline diambil dari `Baselines` (projectId, plot.code).
    - `Future<bool> isPlotFinal(String plotId)` — semua PU `finished` dan tiap PU minimal 1 pohon.
    - `Future<void> finishPu(String puId)` — ditolak (`StateError` + daftar tag) kalau ada pohon dengan `missing`.
    - `Future<void> freezeBaselineIfFirst(String plotId)` — hanya kalau plot final dan belum ada baseline untuk (projectId, plotCode).

- [ ] **Step 1: Test gagal** `evaluate_test.dart`:
  - `complete live tree gives TreeResult`: tinggi 7, TBBC 2, stem 15, lux 50000/15000, dieback 0, jari-jari 1,2/1,0/1,4/0,8, titik (3, '03', 35) → lbdsCm2 ≈ 176,7146, ik 3,51, crownClasses [3,3,3,3,1], vcr 2
  - `missing fields listed`
  - `height change switches measure point` (tinggi 1,2 → drc; ubah ke 1,5 → dbh; stem tetap)
  - `circumference mode converts`
  - `photo needed near threshold` (tipe 01, 22%)
  - `lux under > outside becomes error`
- [ ] **Step 2: Test gagal** `plot_service_test.dart`:
  - `scorePlotOf matches core` (3 PU sesuai test Rencana 1 'skor relatif 3 PU' → total 30/3/18)
  - `finishPu rejects incomplete tree`
  - `baseline frozen once` (finalisasi periode 1 → baseline tersimpan; periode 2 dengan kode plot sama → `scorePlotOf(absolute: true)` memakai baseline periode 1)
  - `baseline json roundtrip`
- [ ] **Step 3:** Jalankan → FAIL
- [ ] **Step 4:** Implementasikan
- [ ] **Step 5:** Jalankan → PASS, lalu jalankan seluruh `flutter test` → PASS
- [ ] **Step 6:** Commit `feat(data): evaluasi pohon & skor plot dari DB`

---

### Task 5: Matematika sensor & pengingat

**Files:**
- Create: `lib/sensors/tilt.dart`, `lib/sensors/reminders.dart`
- Test: `test/sensors/tilt_test.dart`, `test/sensors/reminders_test.dart`

**Interfaces:**
- Produces:
  - `double pitchDeg(double ax, double ay, double az)` — sudut bidik kamera belakang terhadap horizontal: `atan2(-az, sqrt(ax*ax + ay*ay)) * 180/pi`. HP tegak (0, 9,81, 0) → 0°; mengarah ke atas 45° → +45.
  - `class ClinoReading { final double topDeg, bottomDeg; final bool bottomIsDepression; }`
  - `ClinoReading clinoFromLocks(double topPitch, double bottomPitch)` — bottomPitch < 0 → depresi, bottom = |bottomPitch|
  - `bool weatherStale(DateTime? lastLog, DateTime now, int remindMin)` — null → true

- [ ] **Step 1: Test gagal:**
  - `upright phone is level`
  - `45 degree up` (ax 0, ay 6,937, az −6,937 → 45 ± 0,01)
  - `locks to depression`
  - `weather stale after 31 min`
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan
- [ ] **Step 4:** Jalankan → PASS
- [ ] **Step 5:** Commit `feat(sensors): pitch klinometer & pengingat cuaca`

---

### Task 6: Kerangka UI, l10n, profil, daftar hierarki

**Files:**
- Create:
  - `l10n.yaml`, `lib/l10n/app_id.arb`
  - `lib/app.dart` (MaterialApp, tema hijau tua `#2E5E2A`, `InheritedWidget AppScope { AppDb db; Repo repo; }`)
  - `lib/ui/profile_page.dart` (nama pengamat via `shared_preferences`; profil wajib diisi sebelum masuk Beranda)
  - `lib/ui/home_page.dart` (Proyek)
  - `lib/ui/project_page.dart` (Periode + pengaturan: terkunci = hanya baca)
  - `lib/ui/period_page.dart` (Plot)
  - `lib/ui/widgets/name_dialog.dart`
- Modify: `lib/main.dart`, `pubspec.yaml` (`flutter_localizations`, `intl`, `shared_preferences`, `generate: true`)
- Test: `test/ui/navigation_test.dart`

**Interfaces:**
- Consumes: `Repo` (Task 2–4)
- Produces: `AppScope.of(context)`; rute `ProjectPage(projectId)`, `PeriodPage(periodId)`, `PlotPage(plotId)`, `PuPage(puId)`, `TreeFormPage(measurementId)`. Task 7–9 mengisi halaman-halaman ini.

- [ ] **Step 1: Test gagal** `navigation_test.dart` (widget test dengan `AppDb(NativeDatabase.memory())`):
  - `first launch asks observer name`
  - `create project with preset then period then plot`: mengetuk FAB → dialog → nama tampil di daftar
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan. Daftar memakai `StreamBuilder` atas query `watch()` drift. Badge skor plot diambil dari `scorePlotOf`; tampilkan "SEMENTARA" kalau `isPlotFinal == false`.
- [ ] **Step 4:** Jalankan → PASS; `flutter analyze` bersih
- [ ] **Step 5:** Commit `feat(ui): kerangka, l10n, profil, daftar proyek/periode/plot`

---

### Task 7: Halaman Plot & PU (GPS, lereng, cuaca)

**Files:**
- Create: `lib/ui/plot_page.dart`, `lib/ui/pu_page.dart`, `lib/sensors/gps.dart`
- Test: `test/ui/pu_page_test.dart`

**Interfaces:**
- Produces:
  - `abstract class LocationSource { Future<({double lat, double lon, double accuracyM})?> current(); }`
  - `GeolocatorSource implements LocationSource` — izin ditolak, layanan mati, atau timeout 20 detik → null
  - `AppScope` menerima `LocationSource`; test memakai versi palsu

- [ ] **Step 1: Test gagal:**
  - `pu saves without gps when location fails` (LocationSource palsu → null; PU tersimpan, banner peringatan `gpsUnavailable` tampil)
  - `weather prompt when stale` (PU tanpa log → dialog cuaca muncul saat menambah pohon)
  - `finish pu blocked lists incomplete tags`
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan:
  - PlotPage: daftar PU (kode, jumlah pohon, ✓ selesai); tombol "Hitung skor" yang membuka tabel skor PU (sProd/sIk/sVcr/total/kelas/indikator terlemah + skor plot, label SEMENTARA atau Final, toggle Relatif/Absolut).
  - PuPage: header GPS (tombol ambil ulang + akurasi), lereng, chip cuaca (ketuk untuk ganti); daftar pohon dengan status lengkap/kurang; FAB tambah pohon (tag otomatis = nomor terakhir + 1, bisa diubah).
- [ ] **Step 4:** Jalankan → PASS
- [ ] **Step 5:** Commit `feat(ui): halaman plot & PU, GPS, cuaca, hitung skor`

---

### Task 8: Form pohon — identitas, diameter, tinggi, klinometer

**Files:**
- Create: `lib/ui/tree_form_page.dart`, `lib/ui/tree/identity_section.dart`, `lib/ui/tree/size_section.dart`, `lib/ui/clinometer_page.dart`
- Test: `test/ui/tree_form_size_test.dart`

**Interfaces:**
- Consumes: `Repo.setField/addStem`, `evaluateMeasurement`, `clinoFromLocks`, `treeHeight`, `horizontalDistance`
- Produces: `TreeFormPage(measurementId)` berisi satu `ListView` dengan 4 bagian. Bagian 3–4 di Task 9. Hasil (`TreeEval`) dihitung ulang setiap kali stream measurement berubah.

- [ ] **Step 1: Test gagal:**
  - `typing diameter shows LBDS live` (ketik 15 → teks "176,71 cm²" dan "DBH"/"DRC" sesuai tinggi)
  - `dead status hides measurements and requires cause`
  - `clinometer manual entry computes height` (D 10, θa 60%, θb 10% depresi → tinggi terisi 7,00)
  - `slope distance corrected` (miring 10,5 m, lereng 15° → D 10,14)
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan:
  - Bagian 1: tag, jenis (daftar proyek + "Lainnya" + teks), jarak/azimuth, status + kode penyebab kematian.
  - Bagian 2: mode diameter/keliling, daftar batang (+/−), cara ukur tinggi (Forestry Pro: ketik; Klinometer manual: D, skala, θa, θb, depresi?; Klinometer HP: buka `ClinometerPage`), TBBC dengan cara yang sama, panduan titik ukur (ikon info → gambar).
  - `ClinometerPage`: pratinjau `camera`, garis bidik, angka `pitchDeg` langsung dari `sensors_plus`, tombol Kunci Atas lalu Kunci Bawah → kembali dengan `ClinoReading`.
  - Angka memakai keyboard numerik dengan koma desimal.
- [ ] **Step 4:** Jalankan → PASS
- [ ] **Step 5:** Commit `feat(ui): form pohon bagian identitas & ukuran + klinometer HP`

---

### Task 9: Form pohon — kerusakan & tajuk

**Files:**
- Create: `lib/ui/tree/damage_section.dart`, `lib/ui/tree/crown_section.dart`, `lib/ui/widgets/damage_type_picker.dart`, `lib/sensors/light_sensor.dart`
- Test: `test/ui/tree_form_damage_crown_test.dart`

**Interfaces:**
- Consumes: `Repo.addDamagePoint/setField/deleteRow`, `evaluateMeasurement`, `damageTypesOf`
- Produces: bagian 3–4 dari `TreeFormPage`

- [ ] **Step 1: Test gagal:**
  - `damage below threshold shows warning but keeps point` (tipe 01, 15% → teks peringatan, titik tetap ada, IK pohon 0)
  - `basis text appears after choosing type` (pilih 24 → "% dari keseluruhan daun")
  - `code 31 requires note` (tanpa catatan → peringatan; PU tidak bisa ditandai selesai)
  - `fourth damage point button disabled`
  - `lux under > outside shows error`
  - `dieback chooser steps of 5`
  - `crown result shows VCR` (data T12 [3,3,3,3,1] → "VCR 2")
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan:
  - Bagian 3: tombol "Tanpa kerusakan (00/0)", yaitu 0 titik. Hingga 3 kartu titik: lokasi 0–9 (gambar pohon bergaris kode), tipe dari picker (kode, nama, ambang, basis), keparahan %, catatan, tombol foto (`image_picker` → simpan ke folder app), toggle Ragu. Tampilkan pengingat "Catat 3 titik paling parah". IK titik dan IK pohon tampil langsung.
  - Bagian 4: lux luar/bawah (ketik, atau tombol "Baca sensor HP" via `light` yang otomatis mengisi `luxSource = 'sensor HP'`; jam tiap bacaan dicatat otomatis), sumber lux. Atau densiometer bila `crownMethod` itu. Dieback, jari-jari U/T/S/B. Hasil: nisbah, transparansi, kerapatan, diameter tajuk, 5 kelas, VCR.
- [ ] **Step 4:** Jalankan → PASS; seluruh `flutter test` → PASS
- [ ] **Step 5:** Commit `feat(ui): form pohon bagian kerusakan & tajuk`

---

### Task 10: APK & uji lapangan singkat

**Files:** `android/app/src/main/AndroidManifest.xml` (izin lokasi + kamera), `docs/UJI_MANUAL_PLAN2.md`

- [ ] **Step 1:** Tambahkan izin `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, dan `CAMERA`. Nama aplikasi "FHM Tagger".
- [ ] **Step 2:** `flutter build apk --release` → `build/app/outputs/flutter-apk/app-release.apk`. Salin ke `D:\07_APLIKASI_KODE\PROYEK_KODE\FHM_Android\APK\FHM_Tagger_v0.2_<yyyymmdd>.apk`.
- [ ] **Step 3:** Tulis `docs/UJI_MANUAL_PLAN2.md` berisi 10 langkah uji di HP:
  1. profil
  2. proyek preset
  3. plot/PU dengan GPS
  4. pohon hidup lengkap (data T13)
  5. pohon mati
  6. klinometer HP
  7. lux sensor HP
  8. tutup paksa aplikasi lalu buka lagi
  9. tandai PU selesai
  10. hitung skor

  Masing-masing dengan hasil yang diharapkan.
- [ ] **Step 4:** Commit `chore: izin android, APK v0.2, daftar uji manual`

---

## Self-review

- **Cakupan PRD:**
  - §5 struktur data → Task 1–3
  - §6 via core → Task 4
  - §7 alur layar dan prinsip UX → Task 6–9
  - T24 → Task 3
  - Peringatan (ambang, janggal, foto, jeda lux, cuaca, 31/999) → Task 4 dan 9
  - Kunci pengaturan → Task 2
  - Pemilih kode bergambar → Task 9; gambar memakai ilustrasi sederhana dulu, ilustrasi Grace di Rencana 3 (menu Panduan)
- **Masuk Rencana 3:** peta, PDF/XLSX/CSV/SHP, paket .fhmt + impor-gabung, menu Panduan, tren antarperiode, skor & indikator terlemah tingkat plot.
- **Minor tertunda dari Rencana 1 yang ditangani di sini:**
  - 00/0 = 0 titik (Task 9)
  - rentang sudut dan persen divalidasi di form (Task 8–9)
  - PuSummary dibangun hanya lewat `summarizePu` (Task 4)
