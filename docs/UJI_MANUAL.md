# Uji manual FHM Tagger v1.0

Pasang `FHM_Tagger_v1.0_<tanggal>.apk` di HP Android 7.0 atau lebih baru. Centang tiap langkah yang hasilnya sesuai.

| No | Langkah | Hasil yang diharapkan | OK? |
|---|---|---|---|
| 1 | Buka aplikasi pertama kali, isi nama pengamat, Simpan | Masuk ke halaman **Proyek**; nama tampil di pojok kanan atas | |
| 2 | Tambah proyek, centang **Preset jenis reklamasi nikel** | Proyek muncul di daftar; pengaturan bisa diubah (belum terkunci) | |
| 3 | Buat periode → plot → PU (izinkan lokasi) | Halaman PU menampilkan koordinat & akurasi. Ulangi dengan GPS mati: PU tetap tersimpan, muncul peringatan **GPS tidak tersedia** | |
| 4 | Tambah pohon: pilih cuaca, isi tinggi 7, TBBC 2, batang 15 cm, titik kerusakan lokasi 3 tipe 03 keparahan 35, lux 50000 / 15000, dieback 0, jari-jari 1,2 / 1,0 / 1,4 / 0,8 | Tampil DBH 15 cm · LBDS 176,71 cm², IK pohon 3,51, kelas tajuk 3 · 3 · 3 · 3 · 1, **VCR 2**; tidak ada tulisan "Belum diisi" | |
| 5 | Tambah pohon kedua, status **Mati** | Bagian ukuran, kerusakan, tajuk hilang; wajib pilih penyebab kematian; kode 999 minta catatan | |
| 6 | Di tinggi total, ketuk ikon penggaris → **Pakai sensor HP**: bidik puncak → Kunci puncak, bidik pangkal → Kunci pangkal → Pakai | Sudut terisi, tinggi terhitung dan tersimpan | |
| 7 | Di lux luar, ketuk ikon matahari (**Baca sensor HP**) | Angka lux terisi dari sensor HP (atau pesan sensor tidak tersedia) | |
| 8 | Saat mengisi pohon, tutup paksa aplikasi (geser keluar dari daftar aplikasi), buka lagi | Semua kolom yang sudah diketik masih ada | |
| 9 | Di halaman PU ketuk **Tandai selesai** | Ditolak bila ada pohon belum lengkap (menyebut nomor tag); berhasil bila semua lengkap | |
| 10 | Di halaman plot ketuk **Hitung skor** | Tabel skor per PU (produktivitas, kerusakan, tajuk, total, kelas, indikator terlemah) dan skor plot dengan label SEMENTARA/FINAL | |
| 11 | Di halaman periode ketuk **Laporan** → **Laporan PDF** → bagikan ke aplikasi PDF | PDF A4 lanskap: ringkasan plot, rekap PU, tabel 10 kelas, mortalitas + nama penyebab, tren, metadata | |
| 12 | **Excel (XLSX)** dan **CSV (ZIP)** → buka di Excel | 6 lembar/berkas: pohon, titik kerusakan, PU, plot (skor & kelas), tren, metadata; angka & huruf (ñ, ²) tampil benar | |
| 13 | **Shapefile (ZIP, WGS84)** → ekstrak, seret `pu.shp` dan `pohon.shp` ke QGIS | Titik PU & pohon di lokasi benar (CRS EPSG:4326), atribut lengkap, huruf non-ASCII benar | |
| 14 | **Paket data (.fhmt)** dari HP A → kirim ke HP B → di Beranda ketuk ikon **Impor paket** | Data muncul di HP B; impor ulang tidak menggandakan; tag sama dengan isi berbeda memunculkan pilihan **Pakai versi paket / Pertahankan versi HP ini** | |
| 15 | Di halaman plot ketuk ikon **Peta** (online sekali, lalu mode pesawat) | Titik PU berwarna sesuai kelas, posisi Anda (biru), skala; area yang pernah dilihat tetap tampil offline, area baru tampil grid abu-abu | |
| 16 | Beranda → ikon buku (**Panduan**); di form pohon ketuk **Simpan & pohon berikutnya**; isi bilangan desimal di jumlah titik densiometer | Panduan berisi rumus, 17 kode kerusakan, kode kematian, kelas tajuk & VCR, atribusi; form pohon tag berikutnya langsung terbuka; desimal ditolak "Harus bilangan bulat" | |

Catat masalah yang ditemukan (nomor langkah + tangkapan layar) untuk perbaikan.

## Uji tambahan versi 1.2.0

1. Pasang 1.2.0 di atas 1.1.0: proyek lama tetap ada, skor tampil dengan satuan baru.
2. Proyek FHM baku: buat klaster sambil berdiri di titik pusat; cek 4 subplot dan posisinya di peta.
3. Pohon 10 cm di FHM baku: muncul peringatan, tidak ikut dihitung.
4. Proyek reklamasi: impor KML blok; isi a = b = 32; cek jumlah plot dan IS.
5. Gambar batas blok di peta, urungkan satu titik, simpan.
6. Datangi satu titik rencana, "Ambil GPS & mulai", ukur satu tanaman.
7. Tandai satu titik "non-plot", lalu batalkan.
8. Buat laporan XLSX dan PDF; cek metode, luas pembagi, dan intensitas sampling di Metadata.

