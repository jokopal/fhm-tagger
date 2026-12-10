# FHM Tagger

![FHM Tagger: tiga layar aplikasi](docs/images/banner.png)

<p>
  <a href="../../releases/latest"><img alt="Release" src="https://img.shields.io/github/v/release/jokopal/fhm-tagger?color=1F4D2B&label=APK"></a>
  <a href="../../actions/workflows/test.yml"><img alt="Test" src="https://github.com/jokopal/fhm-tagger/actions/workflows/test.yml/badge.svg"></a>
  <img alt="Android 7+" src="https://img.shields.io/badge/Android-7.0%2B-1C1F1A">
  <img alt="Lisensi MIT" src="https://img.shields.io/badge/lisensi-MIT-5A5548">
</p>

Aplikasi Android **offline** untuk pengukuran *Forest Health Monitoring* (FHM) pada tegakan muda, terutama tanaman reklamasi. Pengamat mencatat pohon per plot dan PU di lapangan tanpa sinyal, lalu aplikasi menghitung skor kesehatan dan membuat laporan.

Untuk peneliti, surveyor, praktisi kehutanan, dan pelajar.

## Fitur

- Dua metode plot: **FHM baku** (klaster 4 subplot) dan **FHM penyesuaian reklamasi** (plot tunggal r 7,32 m pada transek, batas blok dari KML/GeoJSON atau digambar di peta, intensitas sampling).
- Produktivitas dalam LBDS per hektare.
- Proyek, periode, klaster/blok, dan subplot/plot dengan koordinat GPS.
- Form pohon: DBH/DRC (otomatis dari tinggi 1,3 m), multibatang, kerusakan (lokasi, tipe, keparahan, foto), tajuk dengan luxmeter atau densiometer.
- Skor 1–30 per PU dan plot: relatif per plot dan absolut terhadap baseline periode pertama.
- Laporan XLSX, CSV, PDF, dan Shapefile (titik PU dan pohon).
- Paket `.fhmt` untuk menggabungkan data antar-HP (dengan riwayat perubahan dan penyelesaian konflik).
- Peta PU berwarna kelas kesehatan, ubin OpenStreetMap tersimpan untuk dipakai offline.
- Panduan metode di dalam aplikasi.

Aturan hitung lengkap ada di [docs/PRD.md](docs/PRD.md) bagian 6.

## Layar

| Proyek | Form pohon | Skor plot |
|---|---|---|
| ![Daftar proyek](docs/images/layar-proyek.png) | ![Form pohon dengan tag aluminium dan baris wajib yang belum diisi](docs/images/layar-form-pohon.png) | ![Skor plot dengan penggaris 1–30](docs/images/layar-skor-plot.png) |
| Proyek, periode, impor paket | Tag bernomor, ukuran dalam font mono, pita oranye menandai isian wajib yang kosong | Total plot di penggaris kelas 1–30; skor produktivitas, kerusakan, tajuk per PU |

Mockup dari Penpot; angka di layar adalah contoh.

## Desain

Tampilan "tally sheet" diturunkan dari alat lapangan FHM: lembar isian kertas, tag aluminium bernomor, dan pita diameter setinggi 1,3 m. Latar kertas dan teks tinta gelap agar layar terbaca di bawah matahari.

![Papan identitas visual: logo, warna, kelas kesehatan, huruf](docs/images/brand.png)

Warna, huruf, dan aturan komponen: [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md).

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
