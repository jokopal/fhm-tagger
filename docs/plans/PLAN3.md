# FHM Tagger — Rencana 3: Laporan, Ekspor, Paket, Peta, Panduan — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Melengkapi v1.0 (PRD §9): tren antarperiode, laporan PDF/XLSX/CSV/SHP dengan metadata metode, paket .fhmt untuk cadangan dan impor-gabung antar-HP, peta PU, menu Panduan, serta perapian lapangan yang tertunda dari Rencana 2.

**Architecture:**
- `lib/report/` membangun model laporan murni (tanpa UI) dari `Repo`: `ReportData`. Setiap penulis file (`pdf_writer`, `xlsx_writer`, `csv_writer`, `shp_writer`) menerima `ReportData` dan mengembalikan byte. Karena itu semuanya bisa diuji tanpa HP.
- `lib/package/` membuat dan membaca paket `.fhmt` (ZIP: `data.json` + `photos/`). Penggabungan memakai UUID.
- UI hanya memanggil fungsi-fungsi itu, menyimpan ke folder sementara, lalu membuka menu Bagikan.

**Tech Stack:** paket `pdf`, `excel`, `archive`, `share_plus`, `flutter_map` + `latlong2`, `http` (cache ubin peta). Shapefile ditulis sendiri (PRD §11).

**Spec:** `docs/PRD.md` §2, §5, §6.7, §7 (Peta, Panduan, tombol Simpan & pohon berikutnya), §8, §10 T25.

## Global Constraints

- Offline penuh. Semua ekspor dan impor berjalan tanpa internet. Hanya ubin peta online yang memakai internet, dan itu opsional.
- Semua laporan dan ekspor menyertakan **Metadata metode** (PRD §8):
  - pengaturan proyek;
  - versi aplikasi;
  - aturan adaptasi: IK = maksimum; celah kelas ke kelas lebih buruk, nilai tepat di batas ke kelas lebih baik; DRC dan DBH dipisah;
  - atribusi.
- SHP memakai WGS84 (EPSG:4326). Isinya `pu.shp` (titik PU + rekap + skor) dan `pohon.shp`. Posisi pohon dihitung dari GPS PU + jarak + azimuth.
- Aturan gabung paket (PRD §8):
  - UUID baru → ditambahkan;
  - UUID sama → yang `updatedAt`-nya lebih baru dipakai, dan versi lama dicatat di riwayat;
  - tag sama di PU sama dengan UUID beda → bentrok, pengguna memilih salah satu.
- Pohon dicocokkan antarperiode lewat no tag di PU dengan kode sama, dalam plot dengan kode sama (PRD §6.7).
- Semua teks UI berasal dari `.arb`.
- Branch `feat/plan3-laporan`. Test: `flutter test`. Commit kecil per task dengan baris penutup Co-Authored-By.

## Review Focus

1. **Paket yang sama diimpor dua kali** → tidak ada baris ganda. Test: `import same package twice is idempotent` (Task 5).
2. **Dua HP mengedit pohon yang sama** → versi terbaru menang, versi lama tercatat di riwayat. Test: `newer updatedAt wins and old goes to change log` (Task 5).
3. **PU tanpa GPS** → tetap ada di XLSX/CSV, dilewati di SHP tanpa crash. Test: `pu without gps skipped in shp` (Task 4).
4. **Nama atau catatan dengan koma, kutip, atau baris baru** → CSV tetap valid. Test: `csv escapes comma quote newline` (Task 3).
5. **Plot hanya punya satu periode** → laporan tren tetap jalan (satu baris) dan skor absolut kosong. Test: `trend with single period` (Task 1).

---

### Task 1: Model laporan & tren

**Files:**
- Create: `lib/report/report_data.dart`, `lib/report/metadata.dart`
- Modify: `lib/core/plot_scoring.dart` (tambah skor indikator dan indikator terlemah tingkat plot)
- Test: `test/report/report_data_test.dart`

**Interfaces:**
- Produces:
  - `PlotScore` mendapat `plotProd`, `plotIk`, `plotVcr` (rata-rata skor PU yang dinilai) dan `plotWeakest`.
  - `class TreeRow` berisi:
    - identitas: plot, pu, tag, jenis, status, deathCause;
    - posisi: distanceM, azimuthDeg;
    - ukuran: heightM, crownBaseM, point, diameterCm, lbdsCm2;
    - tajuk: luxOutside, luxUnder, rN..rW, dieback, lcr, transparency, density, crownDiameter, crownClasses, vcr;
    - kerusakan: points = list (lokasi, tipe, keparahan, bobot lokasi/tipe/keparahan, IK titik), ik;
    - lainnya: doubtful, note, observer, puLat, puLon, treeLat, treeLon.
  - `class PuRow { plot, pu, lat, lon, accuracyM, slopeDeg, observer, nTotal, nDead, mortalityPct, lbdsDbh, lbdsDrc, ik, vcr, PuScore rel, PuScore? abs, deathCauses }`
  - `class TrendRow { plot, pu (null = tingkat plot), period, relTotal, absTotal, mortalityPct }`
  - `class ReportData { Metadata meta; String projectName, periodName; List<PlotReport> plots; List<TreeRow> trees; List<PuRow> pus; List<TrendRow> trend; }` dengan `PlotReport { code, PlotScore rel, PlotScore? abs, bool isFinal }`
  - `Future<ReportData> buildReport(Repo repo, String periodId)`
  - `Metadata { appVersion, settings, rules (List<String>), attribution, generatedAt, observer }`
  - `(double lat, double lon) offsetPosition(double lat, double lon, double distM, double azimuthDeg)`, memakai rumus geodesik bola dengan R = 6371008,8 m
- [ ] **Step 1: Test gagal:**
  - `buildReport rows for one plot` (3 PU, total pohon, mortalitas, skor sama dengan `scorePlotOf`)
  - `trend with single period`
  - `trend across two periods matches by plot and pu code` (periode 2 → baris abs terisi)
  - `offsetPosition 100 m north` (Δlat ≈ 0,000899°)
  - `plot level indicator scores and weakest`
- [ ] **Step 2:** Jalankan → FAIL
- [ ] **Step 3:** Implementasikan
- [ ] **Step 4:** Jalankan → PASS
- [ ] **Step 5:** Commit

### Task 2: XLSX

**Files:** Create `lib/report/xlsx_writer.dart`. Test: `test/report/xlsx_test.dart`.
- Produces: `List<int> buildXlsx(ReportData d)`. Isinya enam sheet:
  - `Tallysheet`, dengan kolom: Plot, PU, No, Jenis, Status, Diameter, Titik ukur, Tinggi, TBBC, Intensitas bawah, Intensitas luar, U, T, S, B, Dieback, lalu Lokasi/Tipe/Keparahan + bobot untuk titik 1–3, IK, VCR;
  - `Rekap PU`, `Kelas skor`, `Skor plot`, `Tren`, `Metadata`.
- [ ] **Test:**
  - `xlsx has six sheets and tallysheet header`
  - `tallysheet row values`: decode dengan `Excel.decodeBytes` → baris 2 berisi tag dan diameter
- [ ] Commit

### Task 3: CSV

**Files:** Create `lib/report/csv_writer.dart`. Test: `test/report/csv_test.dart`.
- Produces: `Map<String, String> buildCsv(ReportData d)` → `pohon.csv`, `titik_kerusakan.csv`, `pu.csv`, `plot.csv`, `metadata.csv`. Ketentuan:
  - UTF-8 dengan BOM agar Excel membaca aksara Indonesia;
  - pemisah koma, desimal titik;
  - escaping RFC 4180.
- [ ] **Test:**
  - `csv escapes comma quote newline`
  - `csv files and headers`
- [ ] Commit

### Task 4: Shapefile

**Files:** Create `lib/report/shp_writer.dart`. Test: `test/report/shp_test.dart`.
- Produces: `Map<String, List<int>> buildShp(ReportData d)` menghasilkan `pu.shp/.shx/.dbf/.prj/.cpg` dan `pohon.*`. Ketentuan:
  - tipe Point (1);
  - DBF dBase III; field C (maks. 254), N dengan desimal; nama field maks. 10 huruf;
  - `.prj` WKT GEOGCS WGS84;
  - `.cpg` "UTF-8".
- [ ] **Test:**
  - `shp header and record bytes` (file code 9994, panjang file, bbox, koordinat x = lon, y = lat little-endian)
  - `dbf header field descriptors and record`
  - `pu without gps skipped in shp`
- [ ] **Verifikasi T25:** buka di QGIS (MCP qgis jika tersambung, atau pyshp/ogr). Atribut terbaca dan posisi sesuai.
- [ ] Commit

### Task 5: Paket .fhmt (ekspor & impor-gabung)

**Files:** Create `lib/package/fhmt.dart`. Test: `test/package/fhmt_test.dart`.
- Produces:
  - `Future<List<int>> exportPackage(AppDb db, String projectId)`: ZIP berisi `data.json` (format = 'fhmt', version 1, semua baris proyek per tabel, termasuk change_log baris-baris itu) dan `photos/<nama>`. Path foto di JSON disimpan relatif.
  - `Future<ImportResult> importPackage(AppDb db, List<int> bytes, {required String photoDir})`. Aturannya:
    - per baris: UUID baru → insert;
    - UUID sama: tabel `measurements` dibandingkan lewat `updatedAt`; tabel lain cukup insert-if-absent, karena tidak punya `updatedAt`. Bila versi dalam paket lebih baru, timpa lalu catat ChangeLog (column '*', oldValue = JSON lama, newValue = JSON baru);
    - tag sama di PU sama dengan UUID beda → tidak di-insert, masuk ke `conflicts`.
  - `ImportResult { int added, updated, skipped; List<TagConflict> conflicts }`
  - `TagConflict { puId, tagNo, localId, Map incoming }`
  - `Future<void> resolveConflict(AppDb db, TagConflict c, {required bool keepIncoming})`
- [ ] **Test:**
  - `export then import into empty db reproduces rows`
  - `import same package twice is idempotent`
  - `newer updatedAt wins and old goes to change log`
  - `older incoming ignored`
  - `same tag different uuid reported as conflict`
  - `resolve conflict keep incoming`
- [ ] Commit

### Task 6: PDF

**Files:** Create `lib/report/pdf_writer.dart`. Test: `test/report/pdf_test.dart`.
- Produces: `Future<List<int>> buildPdf(ReportData d)`, ukuran A4, font bawaan paket `pdf` (Helvetica, cukup untuk teks Latin Indonesia). Halaman:
  1. Ringkasan plot: skor, kelas, indikator terlemah, tindak lanjut (kalimat dari indikator terlemah);
  2. Rekap PU;
  3. Tabel 10 kelas per indikator;
  4. Mortalitas & penyebab;
  5. Tren;
  6. Metadata.
- [ ] **Test:** `pdf starts with %PDF and has pages` dan `pdf contains plot code` (teks dicari lewat konten yang tidak dikompres: `pw.Document(compress: false)` dalam test)
- [ ] Commit

### Task 7: UI laporan & bagikan, impor paket

**Files:**
- Create: `lib/ui/report_page.dart`
- Modify: `period_page.dart` (tombol Laporan), `home_page.dart` (Impor paket), `project_page.dart` (Ekspor paket)
- Test: `test/ui/report_page_test.dart`
- Produces:
  - `ReportPage(periodId)`: pilihan PDF / XLSX / CSV (ZIP) / SHP (ZIP) / Paket .fhmt → simpan ke folder sementara → `Share.shareXFiles`. Fungsi share disuntikkan lewat `AppScope.share` agar bisa diganti di test.
  - Impor: `file_selector`/`file_picker` → `importPackage` → dialog ringkasan + dialog pilih untuk tiap bentrok.
- [ ] **Test:**
  - `report page shares xlsx` (share palsu menerima 1 file berakhiran .xlsx)
  - `import dialog shows conflict choice`
- [ ] Commit

### Task 8: Peta PU

**Files:** Create `lib/ui/map_page.dart`, `lib/ui/map/cached_tiles.dart`. Test: `test/ui/map_test.dart`.
- Produces:
  - `MapPage(plotId)`: titik PU berwarna sesuai kelas (`healthClass` dari skor relatif), posisi pengguna, dan latar ubin OSM.
  - `CachedTileProvider`: ubin disimpan di `<docs>/tiles/z/x/y.png`. Saat offline dan ubin belum ada, tampil ubin kosong bergrid. Skala tampil di peta.
  - `Color classColor(HealthClass?)`.
- [ ] **Test:**
  - `map shows one marker per pu with gps`
  - `classColor distinct per class`
- [ ] Commit

### Task 9: Panduan & perapian lapangan

**Files:**
- Create: `lib/ui/guide_page.dart`
- Modify: `.arb`, `tree_form_page.dart`, `identity_section.dart`, `plot_page.dart`, `fields.dart`
- Isi:
  - **Panduan:** tabel kode kerusakan (dari `defaultDamageTypes`), lokasi 1–9, kode kematian dengan nama (PRD §5), kelas tajuk & VCR, rumus §6, ilustrasi DBH/DRC (halaman panduan Grace yang dirender jadi gambar aset bila ada), atribusi.
  - **Tombol [Simpan & pohon berikutnya]** (PRD §7): kembali ke PU lalu langsung memulai pohon tag berikutnya.
  - **Minor tertunda Rencana 2:**
    - label kode kematian;
    - string yang masih ditulis di kode pindah ke `.arb`;
    - indikator tunggu GPS + cegah PU ganda;
    - kolom bilangan bulat menolak desimal;
    - "Lainnya" tidak tersangkut.
- [ ] **Test:**
  - `death cause labels shown`
  - `save and next opens next tag`
  - `integer field rejects decimal`
  - `guide lists 17 damage codes`
- [ ] Commit

### Task 10: APK v1.0

- [ ] `flutter build apk --release` → `FHM_Android\APK\FHM_Tagger_v1.0_<yyyymmdd>.apk`; versi `1.0.0+1`
- [ ] Perbarui `docs/UJI_MANUAL.md`: tambah langkah 11–16 (laporan PDF/XLSX/CSV/SHP dibuka di QGIS, paket ekspor → impor di HP lain, peta, panduan)
- [ ] Commit

## Self-review

- **Cakupan PRD:**
  - §2 tujuan 3–4 → Task 1–7
  - §6.7 tren → Task 1
  - §7 Peta → Task 8; Panduan & tombol Simpan & pohon berikutnya → Task 9
  - §8 semua keluaran + metadata + impor-gabung + Bagikan → Task 1–7
  - T25 → Task 4
- **Di luar v1 (PRD §9 v1.1/v2):** grafik tren (v1 cukup tabel), Google Drive, bahasa Inggris, MBTiles.
