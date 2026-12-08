# Design system FHM Tagger · "Tally sheet"

![Papan identitas visual](images/brand.png)

Tampilan aplikasi diturunkan dari alat yang dibawa pengamat FHM ke lapangan: tally sheet kertas, tag aluminium bernomor yang dipaku di batang, dan pita diameter yang dililit setinggi 1,3 m. Layar dibaca di bawah matahari, kadang dengan tangan berlumpur, jadi kontras tinggi dan target sentuh besar lebih penting daripada hiasan.

Kode: [`lib/ui/theme.dart`](../lib/ui/theme.dart). Sumber desain: Penpot, berkas "FHM Tagger", halaman "v2 Tallysheet".

## Warna

| Token | Hex | Dipakai untuk | Kontras |
|---|---|---|---|
| `paper` | `#F4F1E8` | latar layar | |
| `sheet` | `#FBF9F3` | baris isian | |
| `ink` | `#1C1F1A` | teks utama, garis judul | 14,8 : 1 di kertas |
| `pencil` | `#5A5548` | label kolom, keterangan | 6,6 : 1 di kertas |
| `rule` | `#CFC8B6` | garis antarbaris | |
| `forest` | `#1F4D2B` | tombol utama, status FINAL | 9,8 : 1 dengan putih |
| `forestTint` | `#E3EADF` | latar terpilih | |
| `laterite` | `#A0401C` | indikator terlemah, peringatan | 5,7 : 1 di kertas |
| `lateriteTint` | `#F3E1D6` | latar peringatan | |
| `tape` | `#FF6B2C` | penanda baris wajib yang kosong (garis, bukan teks) | 5,9 : 1 dengan tinta |
| `aluminium` | `#C9CDD0` | tag nomor pohon | 10,4 : 1 dengan tinta |

### Kelas kesehatan (skor 1–30)

| Skor | Kelas | Hex |
|---|---|---|
| 1–6 | Sangat rendah | `#C62828` |
| 7–12 | Rendah | `#EF6C00` |
| 13–18 | Sedang | `#F9A825` |
| 19–24 | Tinggi | `#7CB342` |
| 25–30 | Sangat tinggi | `#2E7D32` |

Warna kelas selalu didampingi angka dan nama kelas, tidak pernah berdiri sendiri.

## Huruf

Semua berlisensi SIL OFL dan dibundel di `assets/fonts/`.

| Peran | Font | Contoh |
|---|---|---|
| Judul layar, label kolom (huruf besar, spasi 1,2) | Barlow Semi Condensed 600/700 | **Plot Mawar · PU 3** |
| Teks isi | Atkinson Hyperlegible 400/700 | Batang bagian bawah, luka terbuka |
| Angka ukur, kode, nomor tag, koordinat | IBM Plex Mono 400/500 | `012  15,0 cm  3,51` |

Atkinson Hyperlegible dirancang Braille Institute agar I, l, 1 dan 0, O mudah dibedakan. Plex Mono membuat digit sama lebar sehingga kolom angka lurus.

## Bentuk dan komponen

| Komponen | Aturan |
|---|---|
| Sudut | 4 dp untuk tombol, kartu, dialog |
| Judul layar | latar kertas, garis bawah tinta 2 dp, tanpa bayangan |
| Baris isian | label kiri (pensil), nilai kanan (mono), garis `rule` 1 dp |
| Baris wajib kosong | pita `tape` 6 dp di tepi kiri + teks "belum diisi" laterit |
| Kepala bagian | huruf besar Barlow, garis tinta 1 dp, bernomor seperti formulir (1. Identitas, 2. Ukuran, …) |
| Tombol utama | isi hijau hutan, teks putih, tinggi ≥ 48 dp |
| Tombol kedua | garis tinta 1,5 dp, teks tinta |
| Skor plot | penggaris 1–30 dengan pita kelas dan penanda, bukan progress bar |
| Indikator 1–10 | 10 garis tick; nilai ≤ 3 berwarna laterit |
| Tag pohon | kotak aluminium dengan lubang paku, nomor mono besar |

## Ikon aplikasi

<img src="images/ikon.png" width="128" alt="Ikon FHM Tagger">

Tag aluminium yang dililit pita survei oranye, miring 8°, di atas hijau hutan. Tersedia sebagai ikon biasa dan adaptive (Android 8+).

## Yang dihindari

Kartu putih bersudut bulat dengan bayangan, chip berbentuk pil, tombol FAB sebagai aksi utama, angka besar dengan progress bar, ikon semai, emoji, dan warna bawaan framework (mis. Tailwind green-800). Pola-pola itu membuat aplikasi terlihat seperti template.

## Layar

| Proyek | Form pohon | Skor plot |
|---|---|---|
| ![Proyek](images/layar-proyek.png) | ![Form pohon](images/layar-form-pohon.png) | ![Skor plot](images/layar-skor-plot.png) |

Mockup dari Penpot. Angka di layar adalah contoh.
