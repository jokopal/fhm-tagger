// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class LId extends L {
  LId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'FHM Tagger';

  @override
  String get observerName => 'Nama pengamat';

  @override
  String get observerHint => 'Dipakai untuk menandai siapa yang mengisi data';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get add => 'Tambah';

  @override
  String get projects => 'Proyek';

  @override
  String get projectName => 'Nama proyek';

  @override
  String get institution => 'Instansi (opsional)';

  @override
  String get presetNickel => 'Preset jenis reklamasi nikel';

  @override
  String get periods => 'Periode';

  @override
  String get periodName => 'Nama periode (mis. 2026-S2)';

  @override
  String get methodTitle => 'Metode plot';

  @override
  String get methodFhm => 'FHM baku (klaster)';

  @override
  String get methodReklamasi => 'Penyesuaian reklamasi';

  @override
  String get cluster => 'Klaster';

  @override
  String get clusterCode => 'Kode klaster';

  @override
  String get block => 'Blok';

  @override
  String get blockCode => 'Kode blok';

  @override
  String get subplot => 'Subplot';

  @override
  String get plotUnit => 'Plot';

  @override
  String get unitCode => 'Kode plot';

  @override
  String get clusterScore => 'Skor klaster';

  @override
  String get blockScore => 'Skor blok';

  @override
  String get needTwoUnits =>
      'Skor relatif butuh minimal 2 unit pembanding; dengan 1 unit semua skor 10.';

  @override
  String get minDiameter => 'Diameter minimum (cm)';

  @override
  String get plotRadius => 'Jari-jari plot (m)';

  @override
  String get measurePoint => 'Titik ukur diameter';

  @override
  String get pointAuto => 'Otomatis';

  @override
  String get pointDbh => '1,3 m';

  @override
  String get pointDrc => 'Pangkal';

  @override
  String get measureHeight => 'Tinggi ukur (m)';

  @override
  String outsideRadius(String r) {
    return 'Jarak melebihi jari-jari plot ($r m)';
  }

  @override
  String get blockSetup => 'Batas blok & titik plot';

  @override
  String get importBoundary => 'Impor KML/GeoJSON';

  @override
  String get drawBoundary => 'Gambar di peta';

  @override
  String get drawHint =>
      'Ketuk peta untuk menambah sudut batas blok (minimal 3).';

  @override
  String get undo => 'Urungkan';

  @override
  String get noBoundary => 'Belum ada batas blok';

  @override
  String get gridA => 'Jarak antar-transek a (m)';

  @override
  String get gridB => 'Jarak antarplot b (m)';

  @override
  String get gridAzimuth => 'Arah transek (°)';

  @override
  String gridPreview(int n, String ha, String pct) {
    return '$n plot · luas blok $ha ha · IS $pct%';
  }

  @override
  String get lowIntensity =>
      'Intensitas sampling di bawah 10%: rapatkan jarak a atau b';

  @override
  String get createPlots => 'Buat plot';

  @override
  String get plannedPoint =>
      'Titik rencana: ambil GPS setelah sampai di lokasi';

  @override
  String get startHere => 'Ambil GPS & mulai';

  @override
  String get markSkipped => 'Tandai non-plot';

  @override
  String get unskip => 'Batalkan non-plot';

  @override
  String get skipReason => 'Alasan non-plot (jalan, kolam, tebing)';

  @override
  String skippedAs(String reason) {
    return 'Non-plot: $reason';
  }

  @override
  String get planned => 'rencana';

  @override
  String actualIntensity(int n, String pct) {
    return '$n plot terukur · IS aktual $pct%';
  }

  @override
  String get plots => 'Plot';

  @override
  String get plotCode => 'Kode plot';

  @override
  String get provisional => 'SEMENTARA';

  @override
  String get finalLabel => 'FINAL';

  @override
  String get settings => 'Pengaturan metode';

  @override
  String get settingsLocked => 'Terkunci karena proyek sudah berisi data pohon';

  @override
  String get maxStems => 'Maks. batang per pohon';

  @override
  String get crownMethod => 'Metode tajuk';

  @override
  String get crownLux => 'Lux meter';

  @override
  String get crownDensio => 'Densiometer';

  @override
  String get emptyList => 'Belum ada data. Ketuk + untuk menambah.';

  @override
  String get noScore => 'Belum ada skor';

  @override
  String get edit => 'Ubah';

  @override
  String get puCode => 'Kode PU';

  @override
  String get pu => 'PU';

  @override
  String get trees => 'pohon';

  @override
  String get finishPu => 'Tandai selesai';

  @override
  String get finished => 'Selesai';

  @override
  String get gpsUnavailable =>
      'GPS tidak tersedia — PU tersimpan tanpa koordinat';

  @override
  String get gpsRetake => 'Ambil ulang GPS';

  @override
  String get accuracy => 'akurasi';

  @override
  String get slopeDeg => 'Lereng (°)';

  @override
  String get weatherAsk => 'Kondisi cuaca sekarang?';

  @override
  String get weather => 'Cuaca';

  @override
  String get tagNo => 'Nomor tag';

  @override
  String get tag => 'Tag';

  @override
  String get complete => 'Lengkap';

  @override
  String get incomplete => 'Belum lengkap';

  @override
  String get computeScore => 'Hitung skor';

  @override
  String get relative => 'Relatif';

  @override
  String get absolute => 'Absolut';

  @override
  String get noBaseline => 'Belum ada baseline (periode pertama belum final)';

  @override
  String get plotScore => 'Skor plot';

  @override
  String get healthClass => 'Kelas';

  @override
  String get weakest => 'Terlemah';

  @override
  String get productivity => 'Produktivitas';

  @override
  String get damage => 'Kerusakan';

  @override
  String get crown => 'Tajuk';

  @override
  String get clsSangatRendah => 'Sangat rendah';

  @override
  String get clsRendah => 'Rendah';

  @override
  String get clsSedang => 'Sedang';

  @override
  String get clsTinggi => 'Tinggi';

  @override
  String get clsSangatTinggi => 'Sangat tinggi';

  @override
  String treeTitle(String tag) {
    return 'Pohon tag $tag';
  }

  @override
  String get secIdentity => '1. Identitas';

  @override
  String get secSize => '2. Ukuran';

  @override
  String get secDamage => '3. Kerusakan';

  @override
  String get secCrown => '4. Tajuk';

  @override
  String get species => 'Jenis';

  @override
  String get speciesOther => 'Lainnya';

  @override
  String get speciesOtherName => 'Nama jenis lain';

  @override
  String get distanceM => 'Jarak dari pusat PU (m)';

  @override
  String get azimuthDeg => 'Azimut (°)';

  @override
  String get statusAlive => 'Hidup';

  @override
  String get statusDead => 'Mati';

  @override
  String get statusMissing => 'Hilang';

  @override
  String get deathCause => 'Penyebab kematian';

  @override
  String get note => 'Catatan';

  @override
  String get modeDiameter => 'Diameter (cm)';

  @override
  String get modeCircumference => 'Keliling (cm)';

  @override
  String get addStem => 'Tambah batang';

  @override
  String stem(int n) {
    return 'Batang $n';
  }

  @override
  String get heightTotal => 'Tinggi total (m)';

  @override
  String get crownBase => 'TBBC (m)';

  @override
  String get calcHeight => 'Hitung tinggi total';

  @override
  String get calcCrownBase => 'Hitung TBBC';

  @override
  String get measurePointInfo =>
      'DBH = diameter setinggi dada (1,3 m) untuk pohon ≥ 1,3 m. DRC = diameter pangkal batang untuk pohon < 1,3 m. Keduanya dihitung terpisah.';

  @override
  String missingFields(String fields) {
    return 'Belum diisi: $fields';
  }

  @override
  String get fHeight => 'Tinggi total';

  @override
  String get fCrownBase => 'TBBC';

  @override
  String get fStems => 'Diameter/keliling';

  @override
  String get fDieback => 'Dieback';

  @override
  String get fRadii => 'Jari-jari tajuk';

  @override
  String get fLux => 'Lux';

  @override
  String get fDensio => 'Densiometer';

  @override
  String get fDeathCause => 'Penyebab kematian';

  @override
  String get clinoTitle => 'Hitung tinggi (klinometer)';

  @override
  String get slopeDist => 'Jarak miring (m)';

  @override
  String get horizDist => 'Jarak datar D (m)';

  @override
  String get angleTop => 'Sudut puncak θa';

  @override
  String get angleBottom => 'Sudut pangkal θb';

  @override
  String get depression => 'Pangkal di bawah mata (depresi)';

  @override
  String get usePhone => 'Pakai sensor HP';

  @override
  String get use => 'Pakai';

  @override
  String get clinoAim => 'Bidik lalu kunci';

  @override
  String get lockTop => 'Kunci puncak';

  @override
  String get lockBottom => 'Kunci pangkal';

  @override
  String get cameraUnavailable => 'Kamera tidak tersedia — bidik lewat tepi HP';

  @override
  String get noDamage => 'Tanpa kerusakan (00/0)';

  @override
  String get addDamage => 'Tambah titik kerusakan';

  @override
  String get top3Reminder => 'Catat 3 titik paling parah';

  @override
  String get location => 'Lokasi';

  @override
  String get damageType => 'Tipe kerusakan';

  @override
  String get severity => 'Keparahan (%)';

  @override
  String threshold(String v) {
    return 'ambang $v%';
  }

  @override
  String get bCircumference => '% dari keliling batang';

  @override
  String get bRoots => '% dari akar/tunggak';

  @override
  String get bCrown => '% dari tajuk';

  @override
  String get bBranches => '% dari cabang';

  @override
  String get bFoliage => '% dari keseluruhan daun';

  @override
  String get bFree => 'bebas — jelaskan di catatan';

  @override
  String get wBelowThreshold => 'Di bawah ambang — IK titik 0';

  @override
  String get wBelowMinDiameter =>
      'Di bawah diameter minimum metode: tidak ikut dihitung';

  @override
  String get wOddPair => 'Kombinasi lokasi–tipe tidak lazim, periksa lagi';

  @override
  String get wNoteRequired => 'Kode 31 wajib catatan';

  @override
  String get wPhotoNeeded => 'Dekat ambang / ragu — ambil foto';

  @override
  String get wLuxGap => 'Jeda bacaan lux luar & bawah terlalu lama';

  @override
  String get wNote999 => 'Kode 999 wajib catatan';

  @override
  String errorPrefix(String msg) {
    return 'Kesalahan: $msg';
  }

  @override
  String ikPoint(String v) {
    return 'IK titik $v';
  }

  @override
  String ikTree(String v) {
    return 'IK pohon $v';
  }

  @override
  String get photo => 'Foto';

  @override
  String get doubtful => 'Ragu';

  @override
  String get delete => 'Hapus';

  @override
  String get luxOutside => 'Lux luar tajuk';

  @override
  String get luxUnder => 'Lux bawah tajuk';

  @override
  String get readSensor => 'Baca sensor HP';

  @override
  String get sensorUnavailable => 'Sensor cahaya HP tidak tersedia';

  @override
  String get densioSpots => 'Titik terang densiometer';

  @override
  String get densioGrid25 => 'Kisi 25 kotak';

  @override
  String get dieback => 'Dieback (%)';

  @override
  String get radiusN => 'Jari-jari U (m)';

  @override
  String get radiusE => 'Jari-jari T (m)';

  @override
  String get radiusS => 'Jari-jari S (m)';

  @override
  String get radiusW => 'Jari-jari B (m)';

  @override
  String get lcr => 'Nisbah tajuk hidup';

  @override
  String get transparency => 'Transparansi';

  @override
  String get density => 'Kerapatan';

  @override
  String get crownDiameter => 'Diameter tajuk';

  @override
  String get crownClasses => 'Kelas tajuk';

  @override
  String get deleteTree => 'Hapus pohon';

  @override
  String get deleteTreeConfirm =>
      'Hapus pohon ini beserta batang dan titik kerusakannya?';

  @override
  String get report => 'Laporan';

  @override
  String get reportTitle => 'Laporan & ekspor';

  @override
  String get exportPdf => 'Laporan PDF';

  @override
  String get exportXlsx => 'Excel (XLSX)';

  @override
  String get exportCsv => 'CSV (ZIP)';

  @override
  String get exportShp => 'Shapefile (ZIP, WGS84)';

  @override
  String get exportPackage => 'Paket data (.fhmt)';

  @override
  String get exportPackageHint => 'Cadangan / gabung dengan HP lain';

  @override
  String get importPackage => 'Impor paket';

  @override
  String importDone(int added, int updated, int skipped) {
    return 'Impor selesai: $added ditambah, $updated diperbarui, $skipped dilewati';
  }

  @override
  String conflictTitle(String tag) {
    return 'Bentrok: tag $tag';
  }

  @override
  String get conflictBody =>
      'Tag ini sudah ada di PU yang sama dengan data berbeda. Pilih versi yang dipakai.';

  @override
  String get keepIncoming => 'Pakai versi paket';

  @override
  String get keepLocal => 'Pertahankan versi HP ini';

  @override
  String get notPackage => 'Berkas bukan paket FHM Tagger';

  @override
  String get preparing => 'Menyiapkan berkas…';

  @override
  String get map => 'Peta';

  @override
  String get noGpsPu => 'Belum ada PU dengan koordinat GPS di plot ini.';

  @override
  String get death001 => 'mati sejak awal';

  @override
  String get death100 => 'serangga';

  @override
  String get death200 => 'penyakit';

  @override
  String get death300 => 'api';

  @override
  String get death400 => 'hewan';

  @override
  String get death500 => 'cuaca';

  @override
  String get death600 => 'kompetisi';

  @override
  String get death700 => 'manusia/penebangan';

  @override
  String get death800 => 'tidak diketahui';

  @override
  String get death999 => 'lainnya';

  @override
  String get loc1 => 'Akar terbuka & tunggak';

  @override
  String get loc2 => 'Akar & batang bawah';

  @override
  String get loc3 => 'Batang bagian bawah';

  @override
  String get loc4 => 'Batang bawah & atas';

  @override
  String get loc5 => 'Batang bagian atas';

  @override
  String get loc6 => 'Batang di dalam tajuk';

  @override
  String get loc7 => 'Cabang';

  @override
  String get loc8 => 'Pucuk & tunas';

  @override
  String get loc9 => 'Daun';

  @override
  String get invalidNumber => 'Angka tidak valid';

  @override
  String get intRequired => 'Harus bilangan bulat';

  @override
  String get saveNext => 'Simpan & pohon berikutnya';

  @override
  String get guide => 'Panduan';

  @override
  String get total => 'Total';

  @override
  String get waitingGps => 'Menunggu GPS…';

  @override
  String conflictWhere(String plot, String pu) {
    return 'Plot $plot · PU $pu';
  }

  @override
  String conflictVersion(String label, String observer, String time) {
    return '$label: $observer, diubah $time';
  }

  @override
  String get versionLocal => 'HP ini';

  @override
  String get versionIncoming => 'Paket';

  @override
  String get importing => 'Mengimpor paket…';

  @override
  String importFailed(String reason) {
    return 'Impor gagal: $reason';
  }
}
