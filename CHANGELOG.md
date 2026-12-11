# Catatan perubahan

## 1.2.0

- Dua metode plot per proyek: **FHM baku** (klaster 4 subplot, posisi dihitung otomatis, diameter minimum 12,7 cm) dan **FHM penyesuaian reklamasi** (plot tunggal pada transek).
- Metode reklamasi: batas blok dari KML/GeoJSON atau digambar di peta, jarak a × b, titik plot rencana, titik non-plot, intensitas sampling.
- **Produktivitas kini LBDS per hektare** (sebelumnya rata-rata per pohon). Skor proyek lama berubah dan baseline dihitung ulang otomatis.
- Titik ukur diameter bisa dipilih per tanaman (metode reklamasi).
- Paket `.fhmt` versi 2; paket dari 1.1 tetap bisa diimpor.

Pembaruan dari 1.1.0 dipasang langsung di atas versi lama.

## 1.1.0 (8 Des 2026)

Rilis produksi pertama, ditandatangani kunci rilis.

- Tampilan baru "tally sheet": latar kertas, teks tinta, hijau hutan; font Barlow Semi Condensed, Atkinson Hyperlegible, IBM Plex Mono; ikon tag aluminium.
- Paket `.fhmt`: pohon yang dihapus di satu HP ikut terhapus di HP lain dan tidak muncul lagi saat impor paket lama.
- Paket `.fhmt` ditulis langsung ke berkas, foto tidak dimuat ke memori sekaligus.
- Mortalitas di Rekap PU kini menghitung semua pohon tercatat, sama dengan tabel Tren. Tabel Tren punya kolom Status (FINAL/SEMENTARA).
- Metadata laporan memuat atribusi metode lengkap dan daftar tipe kerusakan dengan ambang dan bobotnya.
- CSV: teks yang diawali `=`, `+`, `-`, `@` diberi awalan `'` agar tidak dijalankan sebagai rumus di Excel.
- Peta bisa dibuka sebelum ada PU ber-GPS (berpusat ke titik acuan plot atau posisi HP).
- Ubin peta disimpan atomik; berkas rusak diunduh ulang.

**Pemasangan:** APK 1.0.x ditandatangani kunci debug. Untuk memasang 1.1.0, hapus dulu versi lama (ekspor paket `.fhmt` terlebih dulu bila ada data yang ingin disimpan, lalu impor setelah pasang).

## 1.0.1 / 1.0.0 (8 Des 2026)

Versi uji: input lapangan, skor, laporan, paket, peta, panduan.
