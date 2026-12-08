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
}
