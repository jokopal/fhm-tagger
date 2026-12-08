# FHM Tagger

Aplikasi Android **offline** untuk pengukuran *Forest Health Monitoring* (FHM) pada tegakan muda, terutama tanaman reklamasi. Pengamat mencatat pohon per plot dan PU di lapangan tanpa sinyal, lalu aplikasi menghitung skor kesehatan dan membuat laporan.

Untuk peneliti, surveyor, praktisi kehutanan, dan pelajar.

## Fitur

- Proyek, periode, plot, dan PU dengan koordinat GPS.
- Form pohon: DBH/DRC (otomatis dari tinggi 1,3 m), multibatang, kerusakan (lokasi, tipe, keparahan, foto), tajuk dengan luxmeter atau densiometer.
- Skor 1–30 per PU dan plot: relatif per plot dan absolut terhadap baseline periode pertama.
- Laporan XLSX, CSV, PDF, dan Shapefile (titik PU dan pohon).
- Paket `.fhmt` untuk menggabungkan data antar-HP (dengan riwayat perubahan dan penyelesaian konflik).
- Peta PU berwarna kelas kesehatan, ubin OpenStreetMap tersimpan untuk dipakai offline.
- Panduan metode di dalam aplikasi.

Aturan hitung lengkap ada di [docs/PRD.md](docs/PRD.md) bagian 6.

## Pasang

Unduh APK dari halaman [Releases](../../releases), lalu buka berkasnya di HP (izinkan "pasang aplikasi tidak dikenal"). Butuh Android 7.0 ke atas.

## Build dari kode

Flutter 3.50 / Dart 3.14, JDK 17.

```sh
flutter pub get
flutter test
flutter build apk --release
```

Tanpa `android/key.properties`, APK rilis ditandatangani kunci debug. Format berkas itu:

```properties
storePassword=...
keyPassword=...
keyAlias=...
storeFile=/path/ke/keystore.jks
```

Langkah uji manual di HP: [docs/UJI_MANUAL.md](docs/UJI_MANUAL.md).

## Atribusi metode

Forest Health Monitoring: EMAP, USDA Forest Service & US EPA (1994); FHM Indonesia, ITTO PD 16/95 Rev.2 (F), SEAMEO BIOTROP (2001); versi praktikum Sekolah Vokasi UGM; diadaptasi untuk tegakan muda lahan reklamasi oleh Grace (D4 Pengelolaan Hutan, SV UGM).

Peta: © OpenStreetMap contributors.

## Lisensi

Kode: [MIT](LICENSE). Font yang dibundel memakai SIL Open Font License, lihat [NOTICE.md](NOTICE.md).
