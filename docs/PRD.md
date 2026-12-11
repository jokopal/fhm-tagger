# PRD — FHM Tagger

Versi 1.0 · 8 Desember 2026 · Status: **draf, menunggu persetujuan**

Sumber aturan:
- [G] = panduan Grace, `D:\FHM AI.pdf` (nomor halaman)
- [D] = `D:\diagram alir fhm.pdf`
- [I] = ITTO PD 16/95 Rev.2 (F), BIOTROP 2001 (nomor halaman cetak)
- [J1] = jawaban ronde 1 (kode soal)
- [J2] = jawaban soal ringkas 8 Des
- [S] = **keputusan saya**, disetujui pengguna secara umum ("ikuti saran"). Tandai di sini kalau ada yang tidak sesuai.

---

## 1. Maksud & alasan

Penilaian kesehatan tegakan dengan metode FHM selama ini memakai tallysheet kertas, lalu direkap manual di Excel. Langkah paling rawan salah ada dua: mencocokkan nilai ke tabel 10 kelas secara manual [G hal 20], dan memilih kode kerusakan oleh pengamat yang belum hafal [J1-A3].

**FHM Tagger** adalah aplikasi Android offline. Data per pohon diisi langsung di lapangan, lalu aplikasi menghitung LBDS, IK, VCR, skor per PU, dan skor per plot dengan aturan yang baku. Hasilnya bisa diekspor menjadi laporan dan data GIS.

**Pengguna:** umum, yaitu peneliti, surveyor, praktisi, dan pelajar. Satu HP dipakai satu orang [J1-A4]. Semua pengguna punya hak yang sama, dan hasil langsung keluar setelah data diisi [J1-A2].

**Ukuran keberhasilan:** data dari lapangan langsung menghasilkan skor kesehatan per blok/plot tanpa rekap manual [J1-A7]. Pemantauan dilakukan rutin per semester (musim hujan dan kemarau), dan tren antarperiode terlihat [J1-A6, J2-8].

## 2. Tujuan, bukan tujuan, anti-tujuan

**Tujuan**
1. Mengisi data FHM per pohon secara offline, dengan panduan kode di layar.
2. Menghitung semua indikator dan skor otomatis, dengan aturan yang tercatat di laporan.
3. Memantau pohon yang sama (bertag) dari periode ke periode, lengkap dengan tren skor.
4. Mengekspor PDF, XLSX, CSV, SHP, dan paket data untuk cadangan/gabung.

**Bukan tujuan (v1)**
- Server/cloud, akun login, atau sinkron otomatis.
- Rilis iPhone. Kodenya Flutter sehingga siap untuk iPhone, tapi tidak diuji di v1.
- Indikator FHM lain: lichen, tanah, keanekaragaman.
- Konversi DRC↔DBH (alometri).
- Biomassa/karbon.

**Anti-tujuan** (dianggap gagal meski fiturnya jalan)
- Data hilang karena HP mati, aplikasi tertutup, atau aplikasi di-update.
- Laporan yang tidak menyebutkan aturan/pengaturan yang dipakai, sehingga hasilnya tidak bisa diaudit.
- Aplikasi yang butuh internet untuk mengisi data atau menghitung skor.

## 3. Batasan

- Offline penuh. Data disimpan di HP dalam SQLite [S, J2-1].
- Platform Android, minimal Android 7.0 (API 24) [S]. Layar HP dan tablet didukung [J1-H2].
- Bahasa Indonesia. Semua teks dipisah ke file terjemahan supaya bahasa lain bisa ditambah [J1-H5].
- Dibagikan sebagai APK langsung. Play Store menyusul [J1-H6].
- GPS dari HP biasa meleset 3–10 m, jadi hanya dipakai untuk menandai titik PU [J1-B3].

## 4. Pendekatan

| Pilihan | Kelebihan | Kekurangan |
|---|---|---|
| **A. Flutter + SQLite (dipilih)** | Satu kode untuk Android dan nanti iPhone. Library peta/PDF/Excel lengkap. Sensor kemiringan dan cahaya (Android) bisa dibaca | Ukuran APK sedikit lebih besar |
| B. Kotlin native | Sensor paling akurat, paling hemat | Hanya Android. Pekerjaan UI dan laporan lebih banyak |
| C. Web app (PWA) | Paling cepat dibuat | Tidak bisa membaca sensor cahaya. Penyimpanan browser bisa dihapus oleh sistem |

Pengguna memilih **A** (8 Des).

---

## 5. Struktur data

```
Proyek ─┬─ Pengaturan metode (dikunci setelah data pertama)
        ├─ Daftar jenis tanaman (bisa diedit)
        ├─ Daftar tipe kerusakan (bisa diedit)
        └─ Periode (mis. "2026-S2 Kemarau")
              └─ Plot (kawasan/blok) ── titik acuan GPS
                    └─ PU (lingkaran r = 7,32 m) ── GPS titik tengah
                          └─ Pengukuran pohon (pohon bertag)
                                ├─ batang (1..N diameter)
                                ├─ titik kerusakan (0..3)
                                ├─ tajuk (tinggi, lux, dieback, jari-jari 4 arah)
                                └─ foto (opsional)
```

**Proyek:** nama, instansi, logo, nama pengamat default, preset jenis (kosong / "Reklamasi nikel": sengon laut, sengon buto, johar, bitti, mahoni, jambu mete, kayu putih, salam) [J1-B5, S].

**Pengaturan metode** (per proyek) [S]:
- batas jumlah batang (default 10) [J1-C5];
- daftar tipe kerusakan aktif;
- jeda maksimal bacaan lux (default 60 detik);
- pengingat cuaca (default 30 menit);
- metode tajuk (lux meter / densiometer).

Pengaturan dikunci setelah pohon pertama tersimpan, dan selalu dicetak di laporan.

**Plot** [J1-B1, B4]: no/nama plot, tahun tanam, jenis dominan, luas (ha), titik acuan GPS, kemiringan lereng (°), catatan.

**PU** [J1-B2, B4, E12]:
- no PU, GPS titik tengah (lat, lon, akurasi m), kemiringan lereng;
- tanggal, jam mulai;
- nama pengamat;
- log cuaca: daftar {waktu, cerah/berawan/mendung}, diisi di awal sesi dan bisa diubah kapan saja.

**Pohon bertag** (identitas lintas periode) [J1-B7]: no tag, PU asal, jenis (dari daftar atau "lainnya" + teks), jarak (m) dan azimuth (°) dari titik tengah PU.

**Pengukuran pohon** (per periode):
- status: hidup / mati / hilang. Kalau mati atau hilang, wajib kode penyebab kematian [I hal 12]: 001 mati sejak awal, 100 serangga, 200 penyakit, 300 api, 400 hewan, 500 cuaca, 600 kompetisi, 700 manusia/penebangan, 800 tidak diketahui, 999 lainnya + keterangan;
- tinggi total, tinggi dasar tajuk (TBBC), cara ukur tinggi (Forestry Pro / klinometer HP / klinometer manual + skala °/%);
- diameter per batang beserta mode input (diameter/keliling);
- 0–3 titik kerusakan;
- parameter tajuk;
- catatan bebas, tanda "Ragu".

**Riwayat perubahan** [J1-H3]: setiap edit mencatat {waktu, pengamat, tabel, kolom, nilai lama, nilai baru}. Edit hanya boleh dilakukan pengamat yang menginput data (dicek dari nama pengamat di profil, tanpa login) [S].

Setiap baris memakai UUID supaya data dari beberapa HP bisa digabung tanpa bentrok [S].

---

## 6. Aturan hitung

Semua aturan di bawah ini menjadi unit test (lihat §10).

### 6.0 Metode plot (revisi 11 Des 2026)

Setiap proyek memilih satu dari dua metode saat dibuat. Penilaian pohon (kerusakan §6.3, tajuk §6.4) dan skor 1–10 (§6.6) sama; yang berbeda desain plot, peletakan, dan satuan produktivitas. Metode terkunci setelah pohon pertama.

| Hal | Metode 1: FHM baku (`fhm`) | Metode 2: FHM penyesuaian reklamasi (`reklamasi`) |
|---|---|---|
| Susunan di aplikasi | Klaster → Subplot 1–4 → Pohon | Blok → Plot lingkaran → Pohon |
| Jari-jari | 7,32 m, terkunci | 7,32 m bawaan, bisa diubah (mis. 17,8 m) |
| Penempatan | Pengguna menetapkan pusat Subplot 1; aplikasi menghitung Subplot 2–4 berjarak 36,6 m pada azimut 360°, 120°, 240° | Batas blok + jarak antar-transek (a) dan antarplot (b); aplikasi membuat titik pusat plot pada transek dengan awal acak |
| Diameter minimum | 12,7 cm, bisa diubah | 0 cm (semua tanaman) |
| Titik ukur diameter | 1,3 m (DBH) | per tanaman: 1,3 m atau pangkal; tinggi ukur dicatat |
| Unit skoring | Klaster | Plot |
| Pembanding skor 1–10 | semua klaster dalam satu periode | semua plot dalam satu blok |
| Luas pembagi LBDS | jumlah subplot × π × 7,32² (4 subplot = 673,3 m²) | π × r² per plot (168,3 m² bawaan) |

**Aturan Metode 1**
- Nilai klaster dihitung dari semua pohon 4 subplot yang digabung. Rincian per subplot tetap ditampilkan.
- Pohon hidup dengan diameter di bawah batas tidak ikut indikator maupun mortalitas, dan diberi peringatan.
- Mikroplot dan plot annular belum dicakup.

**Aturan Metode 2**
- a dan b ≥ pembulatan ke atas 2 × r (15 m untuk r 7,32 m).
- Intensitas sampling (IS) = jumlah plot terukur × π × r² ÷ luas blok × 100 %. Target ≥ 10 % (SE.1/MENLHK/SETJEN/KUM.1/1/2024). IS < 10 % diberi peringatan, tidak diblokir. Untuk r 7,32 m, a = b ≤ 41 m memenuhi 10 %.
- Titik plot yang jatuh di tempat yang tidak bisa ditanami (jalan, kolam, tebing) ditandai **non-plot** dengan alasan, tidak dipindahkan, dan tidak dihitung dalam IS.

**Pembanding berisi satu unit** (satu klaster dalam periode, atau satu plot dalam blok) menghasilkan skor 10 untuk semua indikator (§6.6, w = 0). Aplikasi menampilkan peringatan "skor relatif butuh minimal 2 unit".

**Proyek yang dibuat sebelum revisi ini** dianggap Metode 2 tanpa transek. Skornya berubah karena produktivitas kini per hektare, dan baseline dihitung ulang.

Sumber desain: Tallent-Halsell (1994); Mangold (1997); Permenhut P.60/Menhut-II/2009; SE Menteri LHK SE.1/MENLHK/SETJEN/KUM.1/1/2024.

### 6.1 Diameter & LBDS

- **Pilihan titik ukur:** tinggi < 1,3 m → **DRC**; tinggi ≥ 1,3 m → **DBH** [G 16, J1-C2]. Aplikasi menentukannya otomatis dari tinggi, jadi tinggi wajib diisi [S].
- **Input keliling:** d = K ÷ π [J1-C3]. π memakai konstanta bahasa pemrograman [J1-C7].
- **Multibatang:** d = √(d1² + … + dn²) [G 17].
- **LBDS pohon (cm²)** = ¼ × π × d². Untuk rekap dikonversi ke m² (÷ 10.000) [G 7, J1-C4].
- Semua tanaman diukur, tanpa ambang diameter [J1-C1].
- Situasi titik ukur (lereng, miring, menggembung, dll.) hanya tampil sebagai panduan bergambar, tidak menjadi kolom data [J1-C6].

### 6.2 Tinggi pohon

- **Forestry Pro:** tinggi diketik langsung.
- **Klinometer:** H = D × (tan θa + tan θb) bila θb sudut depresi; H = D × (tan θa − tan θb) bila θb sudut elevasi [G 18].
  - Skala %: tan θ = nilai ÷ 100. Skala °: tan dihitung oleh aplikasi [J1-E2].
  - Klinometer HP: sudut dibaca dari sensor kemiringan sambil membidik lewat kamera. Pengguna menekan tombol "Kunci" untuk θa lalu θb. Tanda depresi/elevasi otomatis dari arah kemiringan [J1-E3].
- **Koreksi lereng:** D datar = D miring × cos(sudut lereng) [J1-E4].
- TBBC diukur dengan cara yang sama, dari posisi pengamat yang sama [J1-E2].

### 6.3 Kerusakan (IK)

**Lokasi** (bobot) [G 10]: 0 → 0; 1, 2 → 2,0; 3, 4 → 1,8; 5 → 1,6; 6 → 1,2; 7, 8, 9 → 1,0.

**Tipe, ambang, basis %, dan bobot** [G 9–10, I 99–104, J1-D6, J2-4]:

| Kode | Tipe | Ambang | Basis % | Bobot |
|---|---|---|---|---|
| 01 | Kanker, puru | ≥ 20 | keliling batang | 1,9 |
| 02 | Konk, tubuh buah, pelapukan | – | keliling batang | 1,7 |
| 03 | Luka terbuka | ≥ 20 | keliling batang | 1,5 |
| 04 | Resinosis/gumosis | ≥ 20 | keliling batang | 1,5 |
| 05 | Batang pecah | – | keliling batang | 2,0 |
| 06 | Sarang rayap | ≥ 20 | keliling batang | 1,7 |
| 07 | Liana berkayu [I 104] | ≥ 20 | keliling batang | 1,0 |
| 11 | Batang/akar patah < 0,91 m | – | akar/batang | 2,0 |
| 12 | Brum akar/batang | – | akar | 1,6 |
| 13 | Akar patah/mati > 0,91 m | ≥ 20 | akar | 1,5 |
| 20 | Liana (tajuk) | ≥ 20 | tajuk | 1,0 |
| 21 | Mati pucuk dominan | ≥ 1 | tajuk | 1,3 |
| 22 | Cabang patah/mati | ≥ 20 | cabang | 1,0 |
| 23 | Percabangan/brum berlebihan | ≥ 20 | cabang | 1,0 |
| 24 | Daun/pucuk/tunas rusak | ≥ 30 | daun | 1,0 |
| 25 | Daun berubah warna | ≥ 30 | daun | 1,0 |
| 31 | Lain-lain (keterangan wajib) | – | bebas | 1,0 |

**Bobot keparahan** [G 11, J1-D5]:
- p < 1% → 0;
- p ≥ 1% → bobot = 1,0 + 0,1 × ⌊p ÷ 10⌋, maksimal 1,9. Jadi 1–9 → 1,0; 10–19 → 1,1; …; ≥ 90 → 1,9.

**Gerbang ambang** [J1-D3, D4, J2-4]:
- Kalau tipe punya ambang dan p < ambang: titik tetap disimpan, aplikasi menampilkan peringatan, dan titik itu **tidak dihitung** (IK titik = 0).
- Kalau tipe tidak punya ambang (–), p langsung masuk tabel bobot.

**Perhitungan:**
- IK titik = bobot lokasi × bobot tipe × bobot keparahan [G 10].
- **IK pohon = IK titik terbesar** [J2-2]. Ini sengaja berbeda dari sumber ITTO yang menjumlahkan [I 101], dan dicetak di metadata laporan sebagai "IK = maksimum (adaptasi)".
- Pohon tanpa kerusakan disimpan dengan kode 00/0, IK = 0 [G 8].
- Maksimal 3 titik per pohon. Pengamat diarahkan mencatat **3 titik yang paling parah** [J2-3]. Layar menampilkan pengingat ini.
- Kerusakan berjarak ≤ 1 m dihitung 1 titik. Ini hanya panduan di layar [G 10].
- Pasangan lokasi–tipe tidak dibatasi. Kalau janggal (misal tipe daun 24/25 di lokasi batang), aplikasi memberi peringatan [S].
- Daftar tipe bisa dinonaktifkan atau ditambah per proyek. Tipe baru wajib punya ambang, basis, dan bobot [J1-D7].

### 6.4 Tajuk (VCR)

**Nisbah tajuk hidup (%)** = (tinggi total − TBBC) ÷ tinggi total × 100 [J1-E1].

**Lux meter** [J1-E5–E7, J2-9]:
- Dibaca 1× di luar dan 1× di bawah tajuk.
- Transparansi = bawah ÷ luar × 100. Kerapatan = 100 − transparansi.
- Sumber bacaan dicatat: "alat lux meter" / "sensor HP" / "aplikasi lain".
- Aplikasi mencatat jam kedua bacaan. Kalau jedanya > 60 detik, muncul peringatan.
- Kalau cuaca terakhir dicatat > 30 menit lalu, aplikasi mengingatkan untuk memperbaruinya.
- Kalau bacaan bawah > luar (transparansi > 100%), data ditolak dan diminta ulang [S].

**Densiometer (alternatif)** [I hal 2–3]:
- bukaan tajuk = jumlah titik terang × 1,04 (24 kotak) atau × 1 (25 kotak);
- transparansi = bukaan; kerapatan = 100 − bukaan.

**Crown dieback:** dipilih dalam kelipatan 5% [J1-E10].

**Diameter tajuk** = 2 × rata-rata(jari-jari U, T, S, B) [J2-6; arti "jari-jari" = **S**].

**Kelas** (celah tabel diisi kelas yang lebih buruk [J1-E8]; nilai tepat di batas masuk kelas yang lebih baik [J2-7]):

| Parameter | Baik (3) | Sedang (2) | Jelek (1) |
|---|---|---|---|
| Nisbah tajuk hidup | ≥ 40 | 20 – < 40 | < 20 |
| Kerapatan | ≥ 55 | 25 – < 55 | < 25 |
| Transparansi | ≤ 45 | > 45 – ≤ 70 | > 70 |
| Dieback | ≤ 5 | > 5 – ≤ 25 | > 25 |
| Diameter tajuk (m) | ≥ 10,1 | 2,5 – < 10,1 | < 2,5 |

Catatan:
- Untuk transparansi, batas 70 masuk Sedang dan batas 45 masuk Baik.
- Ambang diameter tajuk tidak diubah. Umur tanaman dicetak di samping hasilnya sebagai konteks [J1-E9].

**VCR** [G 13, J1-E11]:
- 4 = tidak ada nilai 1 dan jumlah nilai 2 ≤ 1;
- 3 = tidak ada nilai 1 dan jumlah nilai 2 ≥ 2;
- 2 = ada nilai 1 tapi tidak semuanya;
- 1 = kelima parameter bernilai 1.

### 6.5 Rekap PU

Pohon yang dihitung hanya pohon **hidup** [J1-B6]. Untuk setiap PU:
- **LBDS-DBH** = jumlah LBDS (m²) pohon DBH ÷ luas unit (ha), satuan m²/ha (§6.0);
- **LBDS-DRC** = jumlah LBDS (m²) pohon DRC ÷ luas unit (ha). Keduanya tidak pernah digabung [J1-C2, J2-5];
- n DBH, n DRC, proporsi DBH/DRC;
- **IK PU** = rata-rata IK pohon;
- **VCR PU** = rata-rata VCR pohon;
- **mortalitas** = (mati + hilang) ÷ semua pohon tercatat × 100, ditampilkan terpisah dari skor, beserta rincian kode penyebab kematian.

Desimal [J1-F6]: LBDS 4, IK 2, VCR 2.

### 6.6 Skor 1–10 (relatif per plot)

Skor dihitung per plot per periode, setelah semua PU dalam plot ditandai "selesai". Sebelum itu tampil pratinjau berlabel **SEMENTARA** [J1-F7].

Untuk setiap indikator X ∈ {LBDS-DBH, LBDS-DRC, IK, VCR}:
- dari PU yang punya nilai X: min, maks, lebar w = (maks − min) ÷ 10 [G 20];
- **indikator naik** (LBDS, VCR): s = ⌊(v − min) ÷ w⌋ + 1, maksimal 10;
- **indikator turun** (IK): s = ⌊(maks − v) ÷ w⌋ + 1, maksimal 10;
- kalau w = 0 → s = 10 [J1-F3].

Dengan rumus ini, nilai yang tepat di batas dua kelas selalu mendapat skor yang lebih tinggi [J1-F2]. Perbandingan memakai toleransi 1e-9 supaya pembulatan komputer tidak menggeser kelas [S].

*Catatan: jawaban F2 menulis "kelas yang lebih tinggi" sekaligus "(> batas bawah, ≤ batas atas)", dan keduanya bertentangan. Saya ikuti maksud utamanya, yaitu kelas yang lebih tinggi [S].*

**Skor produktivitas PU** [J2-5, S]:
- Kalau PU hanya punya satu kelompok (DBH saja atau DRC saja), skornya = skor kelompok itu.
- Kalau punya keduanya: (nDRC × sDRC + nDBH × sDBH) ÷ (nDRC + nDBH).

**Skor total PU** = sProd + sIK + sVCR (3–30) [G 20].

**Skor plot** = rata-rata skor total PU [J1-F4].

**Kelas kesehatan** [G 22, J1-F5]: skor total/plot dibulatkan ke bilangan bulat terdekat (0,5 dibulatkan ke atas) **hanya untuk menentukan kelas** [S]. Angka desimalnya tetap ditampilkan.

| Skor | Kelas |
|---|---|
| 25–30 | Sangat tinggi (sangat sehat) |
| 19–24 | Tinggi (sehat) |
| 13–18 | Sedang |
| 7–12 | Rendah |
| 1–6 | Sangat rendah |

**Label skor 1–10 per indikator** (dari Excel pengguna): 10–9 Sangat sehat, 8–7 Sehat, 6–5 Kurang sehat, 4–3 Sakit, 2–1 Sangat sakit [S].

**Indikator terlemah:** untuk setiap PU dan plot, indikator dengan skor terendah disorot dan ditampilkan bersama teks tindak lanjut [G 22, J1-G4]. Kalau ada skor yang sama, semua yang terendah ditampilkan.

### 6.7 Skor absolut (antarperiode)

[J2-8, pilihan bawaan S]
- **Baseline** = periode pertama sebuah plot yang skornya sudah final. Nilai min, maks, dan w setiap indikator dari periode itu dibekukan.
- Periode berikutnya dinilai dengan rumus §6.6 memakai min/maks/w baseline, lalu dibatasi ke rentang 1–10.
- Laporan tren menampilkan, per plot dan per PU: skor relatif, skor absolut, dan mortalitas tiap periode.
- Pohon dicocokkan antarperiode lewat no tag di PU yang sama. Tag baru (sulaman) diperlakukan sebagai pohon baru [S].

---

## 7. Alur layar

```
Beranda (daftar Proyek)
 └ Proyek ─ Periode ─ daftar Plot (badge skor/kelas)
      └ Plot ─ daftar PU + [Peta] + [Hitung skor] + [Laporan]
           └ PU (header: GPS, lereng, cuaca ▾) ─ daftar pohon
                └ Form pohon (satu layar gulir, 4 bagian):
                   1. Identitas & status   2. Diameter & tinggi
                   3. Kerusakan (0–3)      4. Tajuk
                   [Simpan] [Simpan & pohon berikutnya]
```

**Prinsip UX** [S]:
- Satu pohon = satu layar gulir.
- Tombol besar supaya bisa dipakai dengan sarung tangan.
- Angka diisi dengan keyboard numerik.
- Hasil (LBDS, IK, VCR) langsung muncul di bawah setiap bagian.
- Pemilih kode kerusakan bergambar (ilustrasi Grace), dengan teks basis % muncul setelah tipe dipilih [J1-A3, D3].
- Data otomatis tersimpan setiap kali satu kolom berubah, jadi tidak ada data yang hilang kalau aplikasi tertutup.

**Peta** [J1-B3, S]:
- Titik PU berwarna sesuai kelas kesehatan, ditambah posisi pengguna.
- Latar peta online disimpan di HP saat ada sinyal. Kalau belum tersimpan, tampil latar kosong dengan grid dan skala.

**Panduan:** isi panduan Grace (tabel kode, ilustrasi DBH/DRC, rumus) dan atribusi [J1-H8].

## 8. Laporan & ekspor

Semua laporan dan ekspor menyertakan **Metadata metode**: pengaturan proyek, versi aplikasi, aturan adaptasi (IK = maksimum, aturan celah kelas, DRC/DBH dipisah), dan atribusi.

| Keluaran | Isi |
|---|---|
| **PDF** | Ringkasan plot (skor, kelas, indikator terlemah, tindak lanjut), tabel rekap PU, tabel 10 kelas per indikator, mortalitas, tren antarperiode, metadata |
| **XLSX** | Sheet *Tallysheet* (kolom mengikuti Excel pengguna: Plot, No, Diameter, Tinggi, TBBC, Intensitas bawah/luar, U/T/S/B, Dieback, Lokasi/Tipe/Keparahan + bobot), *Rekap PU*, *Kelas skor*, *Skor plot*, *Tren*, *Metadata* |
| **CSV** | Satu file per tabel (pohon, titik kerusakan, PU, plot) |
| **SHP** | `pu.shp` (titik, atribut rekap + skor) dan `pohon.shp` (titik dihitung dari GPS PU + jarak + azimuth). Koordinat WGS84 (EPSG:4326) |
| **Paket .fhmt** | ZIP berisi JSON seluruh proyek + foto. Dipakai untuk cadangan dan untuk menggabungkan data dari HP lain |

**Impor/gabung paket** [J2-1, S]:
- Baris dengan UUID baru → ditambahkan.
- UUID yang sama → versi dengan waktu ubah terbaru yang dipakai, dan versi lama masuk riwayat.
- Tag yang sama di PU yang sama tapi UUID berbeda → ditandai sebagai bentrok, pengguna memilih salah satu.

Semua file dibagikan lewat menu Bagikan Android (WA, Drive, email, USB).

## 9. Fase rilis

| Fase | Isi |
|---|---|
| **v1.0 (MVP)** | Proyek/periode/plot/PU/pohon. Seluruh aturan §6. Klinometer HP + input manual. Lux manual + sensor HP + densiometer. GPS, foto, riwayat. Panduan kode. Peta sederhana. PDF/XLSX/CSV/SHP/paket. Impor-gabung |
| v1.1 | Mode latihan kalibrasi bergambar [J1-H7]. Grafik tren. Cadangan ke Google Drive. Bahasa Inggris |
| v2 | Build iPhone. Impor peta offline (MBTiles/ortofoto). Pilihan IK "jumlah (ITTO)" untuk keperluan perbandingan literatur |

## 10. Kriteria penerimaan (contoh angka = unit test)

| # | Masukan | Hasil yang diharapkan |
|---|---|---|
| T1 | d = 15 cm | LBDS 176,7146 cm² = 0,0177 m² |
| T2 | keliling 47,12 cm | d = 14,999 cm |
| T3 | batang 10 cm & 8 cm | d gabungan 12,806 cm |
| T4 | D = 10 m, θa 60%, θb 10% depresi | H = 7,00 m |
| T5 | D = 10 m, θa 30°, θb 5° depresi | H = 6,648 m |
| T6 | D miring 10,5 m, lereng 15° | D datar 10,142 m |
| T7 | tinggi 1,2 m | titik ukur = DRC |
| T8 | H 7 m, TBBC 2 m | nisbah 71,43% → Baik |
| T9 | lux luar 50.000, bawah 15.000 | transparansi 30% (Baik), kerapatan 70% (Baik) |
| T10 | nisbah tepat 40% / transparansi tepat 70% | Baik / Sedang |
| T11 | jari-jari 1,2; 1,0; 1,4; 0,8 m | diameter tajuk 2,2 m → Jelek |
| T12 | kelas tajuk [3,3,3,3,1] / [3,2,3,3,3] / [2,2,3,3,3] / [1,1,1,1,1] | VCR 2 / 4 / 3 / 1 |
| T13 | lokasi 3, tipe 03, 35% | IK 1,8 × 1,5 × 1,3 = 3,51 |
| T14 | titik A IK 3,51 + titik B lokasi 9, tipe 24, 40% | IK pohon = 3,51 (maks) |
| T15 | tipe 01, 15% | peringatan, IK titik 0, data tersimpan |
| T16 | tipe 05, 5% (tanpa ambang) | bobot keparahan 1,0, dihitung |
| T17 | keparahan 0,5% | bobot 0 |
| T18 | nilai PU LBDS 0,001 / 0,002 / 0,003 | w 0,0002 → skor 1 / 6 / 10 |
| T19 | IK PU 0 / 1 / 2 | w 0,2 → skor 10 / 6 / 1 |
| T20 | semua PU bernilai sama | skor 10 |
| T21 | PU: 6 DRC skor 8, 4 DBH skor 5 | sProd 6,8 |
| T22 | skor total 18,5 | kelas Tinggi (dibulatkan 19) |
| T23 | pohon mati | tidak ikut rata-rata, mortalitas PU naik, kode penyebab wajib |
| T24 | HP dimatikan paksa saat mengisi form | data sampai kolom terakhir yang terisi tetap ada |
| T25 | ekspor SHP | terbuka di QGIS dengan atribut lengkap, posisi sesuai |

Catatan T18: v = 0,002 → ⌊0,001 ÷ 0,0002⌋ + 1 = 6. Nilai ini tepat di batas kelas 5|6, dan mendapat skor yang lebih tinggi (6).

## 11. Diserahkan ke pembuat

- Pilihan library Flutter (SQLite, peta, PDF, Excel, sensor), dengan syarat semuanya berlisensi bebas dan bekerja offline.
- Penulis shapefile: boleh menulis sendiri (format titik sederhana: .shp/.shx/.dbf/.prj).
- Struktur kode dan desain visual, mengikuti prinsip UX §7.
- Ikon dan warna. Saran: hijau tua seperti panduan Grace.

## 12. Atribusi

> Metode: Forest Health Monitoring — EMAP, USDA Forest Service & US EPA (1994); FHM Indonesia, ITTO PD 16/95 Rev.2 (F), SEAMEO BIOTROP (2001); versi praktikum Sekolah Vokasi UGM; diadaptasi untuk tegakan muda lahan reklamasi oleh Grace (D4 Pengelolaan Hutan, SV UGM).
