# Rencana 4: Dua metode plot (v1.2.0)

> Dikerjakan langsung di sesi (superpowers:executing-plans), TDD per task, satu commit per task.

**Tujuan:** proyek bisa memakai FHM baku (klaster) atau FHM penyesuaian reklamasi (plot pada transek), dengan produktivitas per hektare.

**Spec:** `docs/PRD.md` §6.0, §6.5.

**Arsitektur:** tabel `Plots`/`Pus` tetap dipakai. Metode 1: Plot = klaster, PU = subplot. Metode 2: Plot = blok, PU = plot lingkaran. Label layar mengikuti metode. Mesin hitung tetap murni (`lib/core`), skema database naik ke versi 2.

## Batasan

- Nilai: r 7,32 m; jarak subplot 36,6 m; azimut 360/120/240; diameter minimum 12,7 cm (M1) dan 0 (M2); IS ≥ 10 %.
- Data v1.1 harus terbuka tanpa hilang. Paket `.fhmt` versi 1 tetap bisa diimpor.
- Teks UI Bahasa Indonesia di `lib/l10n/app_id.arb`.
- Tanpa email pribadi di commit.

## Hal yang perlu diwaspadai

1. Hanya satu unit pembanding → semua skor 10; harus ada peringatan (Task 3).
2. Baseline lama (rata-rata per pohon) tidak sebanding dengan nilai per hektare; harus dihitung ulang, juga yang datang dari paket v1 (Task 2, 8).
3. Subplot belum lengkap (misalnya 3 dari 4): luas pembagi mengikuti jumlah subplot yang ada, dan klaster berstatus SEMENTARA (Task 3).
4. Batas blok dari KML/GeoJSON rusak atau berisi garis/titik saja: ditolak dengan pesan, tidak crash (Task 6).
5. Blok sangat besar dengan a, b kecil menghasilkan ribuan titik: ditolak di atas 2.000 titik (Task 6).

---

### Task 1: Pengaturan metode

**Berkas:** ubah `lib/data/settings.dart`, `lib/data/repo.dart`; test `test/data/settings_test.dart`.

**Menghasilkan:** `ProjectSettings.method` ('fhm' | 'reklamasi'), `radiusM`, `minDiameterCm`; getter `unitAreaM2`; `ProjectSettings.fhm()` dan `.reklamasi()`; `Repo.createProject(..., String method = 'reklamasi')`.

**Test:** JSON lama tanpa `method` → `reklamasi`, r 7.32, min 0. `fhm()` → min 12.7, r 7.32. `unitAreaM2` ≈ 168.334. `fromJson` metode `fhm` memaksa r 7.32.

### Task 2: Produktivitas per hektare dan migrasi baseline

**Berkas:** ubah `lib/core/pu_summary.dart`, `lib/data/repo.dart`, `lib/data/db.dart`; test `test/core/pu_summary_test.dart`, `test/data/plot_service_test.dart`.

**Menghasilkan:** `summarizePu(List<TreeResult> trees, {required double areaM2})` → `lbdsDbh`/`lbdsDrc` dalam m²/ha; `Repo.rebuildBaselines()`.

**Test:** satu pohon d 15 cm, area 168.334 → 1.0498 (±1e-4); area 673.336 → 0.2624. Database dengan baseline lama: setelah `rebuildBaselines()`, baseline = tabel periode final paling awal dalam satuan m²/ha. Test PRD T1–T23 yang menyangkut LBDS rata-rata disesuaikan, angka skor (T18–T20) tetap.

### Task 3: Diameter minimum dan unit skoring per metode

**Berkas:** ubah `lib/data/evaluate.dart`, `lib/data/repo.dart`; test `test/data/evaluate_test.dart`, `test/data/method_scoring_test.dart` (baru).

**Menghasilkan:** peringatan `belowMinDiameter` (pohon tidak masuk rekap); `Repo.scoreUnits(String periodId, {String? plotId, bool absolute = false}) → PlotScore` (M1: kunci = kode klaster, semua klaster satu periode; M2: kunci = kode plot dalam blok); `Repo.isUnitPoolFinal(...)`; `scorePlotOf` memanggil `scoreUnits`. Baseline M1 memakai `plotCode = '*'`.

**Test:** M1 pohon 10 cm → peringatan dan `nTotal` klaster tidak bertambah. M1 dua klaster (A: pohon 20 cm di tiap subplot; B: 15 cm) → LBDS A > B, skor produktivitas A = 10, B = 1. M1 satu klaster → semua skor 10 dan `units == 1`. M1 klaster dengan 3 subplot → area 505.0 m², tidak final. M2 hasil sama dengan perilaku lama untuk urutan skor.

### Task 4: Skema 2 dan penempatan subplot (Metode 1)

**Berkas:** ubah `lib/data/db.dart` (+ `db.g.dart`), `lib/data/repo.dart`; buat `lib/core/geo.dart` (pindahkan `offsetPosition`); test `test/data/migration_test.dart`, `test/core/geo_test.dart`.

**Menghasilkan:** kolom `pus.planned` (bool), `pus.skip_reason` (teks), `plots.boundary_json`, `plots.grid_a`, `plots.grid_b`, `plots.grid_azimuth`, `measurements.measure_point`, `measurements.measure_height_m`; `List<(double,double)> subplotCenters(double lat, double lon)`; `Repo.createCluster(String periodId, String code, {double? lat, double? lon})` membuat Subplot 1–4.

**Test:** buka database versi 1 → kolom baru ada, data utuh. `subplotCenters(-3.5, 122.1)` → 4 titik; titik 2 lat ≈ -3.499671; jarak titik 2–4 dari titik 1 = 36.6 ± 0.01 m; azimut 360/120/240.

### Task 5: Layar sesuai metode

**Berkas:** ubah `home_page.dart` (pilih metode saat membuat proyek), `project_page.dart`, `plot_page.dart`, `pu_page.dart`, `tree_form_page.dart`, `tree/identity_section.dart`, `app_id.arb`; test `test/ui/method_test.dart`.

**Menghasilkan:** label "Klaster/Subplot" (M1) atau "Blok/Plot" (M2); M1 "Klaster baru" membuat 4 subplot dari GPS; M2 pilihan titik ukur per tanaman (1,3 m / pangkal) + tinggi ukur; peringatan jarak pohon > r; peringatan "butuh minimal 2 unit".

**Test:** buat proyek M1 → tombol "Klaster baru" → muncul Subplot 1–4. Proyek M2 → label "Blok". Pohon dengan jarak 8 m pada r 7,32 → peringatan. Memilih "pangkal" pada pohon tinggi 3 m → titik ukur DRC.

### Task 6: Batas blok dan titik transek (inti, Metode 2)

**Berkas:** buat `lib/core/transect.dart`, `lib/io/boundary.dart`; tambah paket `xml`; test `test/core/transect_test.dart`, `test/io/boundary_test.dart`.

**Menghasilkan:** `double polygonAreaM2(List<(double,double)>)`; `List<(double,double)> transectPoints(List<(double,double)> polygon, {required double a, required double b, required double azimuthDeg, required double startA, required double startB})`; `double samplingIntensityPct(int plots, double unitAreaM2, double blockAreaM2)`; `List<(double,double)> parseBoundary(String fileName, List<int> bytes)` (KML, GeoJSON Polygon).

**Test:** blok persegi 128 × 128 m, a = b = 32, mulai 16/16, azimut 0 → 16 titik, semua di dalam, jarak tetangga 32 ± 0.1 m. IS 1 plot per 1.024 m² = 16.4 %. a atau b < 15 → `ArgumentError`. > 2.000 titik → `ArgumentError`. KML dan GeoJSON contoh → luas sama ± 1 %. Berkas tanpa poligon → `FormatException`.

### Task 7: Layar blok dan peta (Metode 2)

**Berkas:** buat `lib/ui/block_setup_page.dart`; ubah `map_page.dart`, `plot_page.dart`, `app_id.arb`; test `test/ui/block_setup_test.dart`.

**Menghasilkan:** impor KML/GeoJSON (lewat `AppIo.pickFile`) atau ketuk titik di peta (urungkan, simpan); isian a, b, arah transek; pratinjau jumlah titik dan IS; "Buat plot" membuat PU `planned`; tandai non-plot dengan alasan; ambil GPS saat plot mulai diukur; IS aktual di layar blok.

**Test:** impor KML persegi → a = b = 32 → "16 plot", "IS 16,4%". a = 50 → peringatan IS < 10 %. Tandai non-plot → plot tidak dihitung dalam IS dan tidak menghalangi status FINAL.

### Task 8: Laporan dan paket

**Berkas:** ubah `report_data.dart`, `tables.dart`, `metadata.dart`, `shp_writer.dart`, `fhmt.dart`, `guide_page.dart`; test `test/report/*`, `test/package/fhmt_test.dart`.

**Menghasilkan:** kolom LBDS "(m²/ha)"; metadata memuat metode, r, luas pembagi, diameter minimum, a × b, IS; aturan metode diperbarui; tabel plot non-plot beserta alasan; `fhmtVersion = 2` (impor menerima 1 dan 2, baseline dari paket versi 1 dibuang lalu dihitung ulang); panduan menjelaskan kedua metode dan langkah pembuatan plot.

**Test:** XLSX memuat "m²/ha" dan "Metode"; impor paket versi 1 → data masuk, baseline dihitung ulang; paket versi 2 bolak-balik membawa batas blok.

### Task 9: Rilis 1.2.0

**Berkas:** `pubspec.yaml` (1.2.0+4), `version.dart`, `CHANGELOG.md`, `README.md`, `docs/UJI_MANUAL.md`.

Suite penuh, analyze, build APK bertanda tangan kunci rilis, verifikasi sertifikat sama dengan 1.1.0. Push dan GitHub Release **hanya setelah Anda setujui hasil uji di HP**.
