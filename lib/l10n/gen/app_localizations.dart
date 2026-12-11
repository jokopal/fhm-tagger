import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L
/// returned by `L.of(context)`.
///
/// Applications need to include `L.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L.localizationsDelegates,
///   supportedLocales: L.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L.supportedLocales
/// property.
abstract class L {
  L(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L of(BuildContext context) {
    return Localizations.of<L>(context, L)!;
  }

  static const LocalizationsDelegate<L> delegate = _LDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('id')];

  /// No description provided for @appTitle.
  ///
  /// In id, this message translates to:
  /// **'FHM Tagger'**
  String get appTitle;

  /// No description provided for @observerName.
  ///
  /// In id, this message translates to:
  /// **'Nama pengamat'**
  String get observerName;

  /// No description provided for @observerHint.
  ///
  /// In id, this message translates to:
  /// **'Dipakai untuk menandai siapa yang mengisi data'**
  String get observerHint;

  /// No description provided for @save.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In id, this message translates to:
  /// **'Tambah'**
  String get add;

  /// No description provided for @projects.
  ///
  /// In id, this message translates to:
  /// **'Proyek'**
  String get projects;

  /// No description provided for @projectName.
  ///
  /// In id, this message translates to:
  /// **'Nama proyek'**
  String get projectName;

  /// No description provided for @institution.
  ///
  /// In id, this message translates to:
  /// **'Instansi (opsional)'**
  String get institution;

  /// No description provided for @presetNickel.
  ///
  /// In id, this message translates to:
  /// **'Preset jenis reklamasi nikel'**
  String get presetNickel;

  /// No description provided for @periods.
  ///
  /// In id, this message translates to:
  /// **'Periode'**
  String get periods;

  /// No description provided for @periodName.
  ///
  /// In id, this message translates to:
  /// **'Nama periode (mis. 2026-S2)'**
  String get periodName;

  /// No description provided for @methodTitle.
  ///
  /// In id, this message translates to:
  /// **'Metode plot'**
  String get methodTitle;

  /// No description provided for @methodFhm.
  ///
  /// In id, this message translates to:
  /// **'FHM baku (klaster)'**
  String get methodFhm;

  /// No description provided for @methodReklamasi.
  ///
  /// In id, this message translates to:
  /// **'Penyesuaian reklamasi'**
  String get methodReklamasi;

  /// No description provided for @cluster.
  ///
  /// In id, this message translates to:
  /// **'Klaster'**
  String get cluster;

  /// No description provided for @clusterCode.
  ///
  /// In id, this message translates to:
  /// **'Kode klaster'**
  String get clusterCode;

  /// No description provided for @block.
  ///
  /// In id, this message translates to:
  /// **'Blok'**
  String get block;

  /// No description provided for @blockCode.
  ///
  /// In id, this message translates to:
  /// **'Kode blok'**
  String get blockCode;

  /// No description provided for @subplot.
  ///
  /// In id, this message translates to:
  /// **'Subplot'**
  String get subplot;

  /// No description provided for @plotUnit.
  ///
  /// In id, this message translates to:
  /// **'Plot'**
  String get plotUnit;

  /// No description provided for @unitCode.
  ///
  /// In id, this message translates to:
  /// **'Kode plot'**
  String get unitCode;

  /// No description provided for @clusterScore.
  ///
  /// In id, this message translates to:
  /// **'Skor klaster'**
  String get clusterScore;

  /// No description provided for @blockScore.
  ///
  /// In id, this message translates to:
  /// **'Skor blok'**
  String get blockScore;

  /// No description provided for @needTwoUnits.
  ///
  /// In id, this message translates to:
  /// **'Skor relatif butuh minimal 2 unit pembanding; dengan 1 unit semua skor 10.'**
  String get needTwoUnits;

  /// No description provided for @minDiameter.
  ///
  /// In id, this message translates to:
  /// **'Diameter minimum (cm)'**
  String get minDiameter;

  /// No description provided for @plotRadius.
  ///
  /// In id, this message translates to:
  /// **'Jari-jari plot (m)'**
  String get plotRadius;

  /// No description provided for @measurePoint.
  ///
  /// In id, this message translates to:
  /// **'Titik ukur diameter'**
  String get measurePoint;

  /// No description provided for @pointAuto.
  ///
  /// In id, this message translates to:
  /// **'Otomatis'**
  String get pointAuto;

  /// No description provided for @pointDbh.
  ///
  /// In id, this message translates to:
  /// **'1,3 m'**
  String get pointDbh;

  /// No description provided for @pointDrc.
  ///
  /// In id, this message translates to:
  /// **'Pangkal'**
  String get pointDrc;

  /// No description provided for @measureHeight.
  ///
  /// In id, this message translates to:
  /// **'Tinggi ukur (m)'**
  String get measureHeight;

  /// No description provided for @outsideRadius.
  ///
  /// In id, this message translates to:
  /// **'Jarak melebihi jari-jari plot ({r} m)'**
  String outsideRadius(String r);

  /// No description provided for @blockSetup.
  ///
  /// In id, this message translates to:
  /// **'Batas blok & titik plot'**
  String get blockSetup;

  /// No description provided for @importBoundary.
  ///
  /// In id, this message translates to:
  /// **'Impor KML/GeoJSON'**
  String get importBoundary;

  /// No description provided for @drawBoundary.
  ///
  /// In id, this message translates to:
  /// **'Gambar di peta'**
  String get drawBoundary;

  /// No description provided for @drawHint.
  ///
  /// In id, this message translates to:
  /// **'Ketuk peta untuk menambah sudut batas blok (minimal 3).'**
  String get drawHint;

  /// No description provided for @undo.
  ///
  /// In id, this message translates to:
  /// **'Urungkan'**
  String get undo;

  /// No description provided for @noBoundary.
  ///
  /// In id, this message translates to:
  /// **'Belum ada batas blok'**
  String get noBoundary;

  /// No description provided for @gridA.
  ///
  /// In id, this message translates to:
  /// **'Jarak antar-transek a (m)'**
  String get gridA;

  /// No description provided for @gridB.
  ///
  /// In id, this message translates to:
  /// **'Jarak antarplot b (m)'**
  String get gridB;

  /// No description provided for @gridAzimuth.
  ///
  /// In id, this message translates to:
  /// **'Arah transek (°)'**
  String get gridAzimuth;

  /// No description provided for @gridPreview.
  ///
  /// In id, this message translates to:
  /// **'{n} plot · luas blok {ha} ha · IS {pct}%'**
  String gridPreview(int n, String ha, String pct);

  /// No description provided for @lowIntensity.
  ///
  /// In id, this message translates to:
  /// **'Intensitas sampling di bawah 10%: rapatkan jarak a atau b'**
  String get lowIntensity;

  /// No description provided for @createPlots.
  ///
  /// In id, this message translates to:
  /// **'Buat plot'**
  String get createPlots;

  /// No description provided for @plannedPoint.
  ///
  /// In id, this message translates to:
  /// **'Titik rencana: ambil GPS setelah sampai di lokasi'**
  String get plannedPoint;

  /// No description provided for @startHere.
  ///
  /// In id, this message translates to:
  /// **'Ambil GPS & mulai'**
  String get startHere;

  /// No description provided for @markSkipped.
  ///
  /// In id, this message translates to:
  /// **'Tandai non-plot'**
  String get markSkipped;

  /// No description provided for @unskip.
  ///
  /// In id, this message translates to:
  /// **'Batalkan non-plot'**
  String get unskip;

  /// No description provided for @skipReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan non-plot (jalan, kolam, tebing)'**
  String get skipReason;

  /// No description provided for @skippedAs.
  ///
  /// In id, this message translates to:
  /// **'Non-plot: {reason}'**
  String skippedAs(String reason);

  /// No description provided for @planned.
  ///
  /// In id, this message translates to:
  /// **'rencana'**
  String get planned;

  /// No description provided for @actualIntensity.
  ///
  /// In id, this message translates to:
  /// **'{n} plot terukur · IS aktual {pct}%'**
  String actualIntensity(int n, String pct);

  /// No description provided for @plots.
  ///
  /// In id, this message translates to:
  /// **'Plot'**
  String get plots;

  /// No description provided for @plotCode.
  ///
  /// In id, this message translates to:
  /// **'Kode plot'**
  String get plotCode;

  /// No description provided for @provisional.
  ///
  /// In id, this message translates to:
  /// **'SEMENTARA'**
  String get provisional;

  /// No description provided for @finalLabel.
  ///
  /// In id, this message translates to:
  /// **'FINAL'**
  String get finalLabel;

  /// No description provided for @settings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan metode'**
  String get settings;

  /// No description provided for @settingsLocked.
  ///
  /// In id, this message translates to:
  /// **'Terkunci karena proyek sudah berisi data pohon'**
  String get settingsLocked;

  /// No description provided for @maxStems.
  ///
  /// In id, this message translates to:
  /// **'Maks. batang per pohon'**
  String get maxStems;

  /// No description provided for @crownMethod.
  ///
  /// In id, this message translates to:
  /// **'Metode tajuk'**
  String get crownMethod;

  /// No description provided for @crownLux.
  ///
  /// In id, this message translates to:
  /// **'Lux meter'**
  String get crownLux;

  /// No description provided for @crownDensio.
  ///
  /// In id, this message translates to:
  /// **'Densiometer'**
  String get crownDensio;

  /// No description provided for @emptyList.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data. Ketuk + untuk menambah.'**
  String get emptyList;

  /// No description provided for @noScore.
  ///
  /// In id, this message translates to:
  /// **'Belum ada skor'**
  String get noScore;

  /// No description provided for @edit.
  ///
  /// In id, this message translates to:
  /// **'Ubah'**
  String get edit;

  /// No description provided for @puCode.
  ///
  /// In id, this message translates to:
  /// **'Kode PU'**
  String get puCode;

  /// No description provided for @pu.
  ///
  /// In id, this message translates to:
  /// **'PU'**
  String get pu;

  /// No description provided for @trees.
  ///
  /// In id, this message translates to:
  /// **'pohon'**
  String get trees;

  /// No description provided for @finishPu.
  ///
  /// In id, this message translates to:
  /// **'Tandai selesai'**
  String get finishPu;

  /// No description provided for @finished.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get finished;

  /// No description provided for @gpsUnavailable.
  ///
  /// In id, this message translates to:
  /// **'GPS tidak tersedia — PU tersimpan tanpa koordinat'**
  String get gpsUnavailable;

  /// No description provided for @gpsRetake.
  ///
  /// In id, this message translates to:
  /// **'Ambil ulang GPS'**
  String get gpsRetake;

  /// No description provided for @accuracy.
  ///
  /// In id, this message translates to:
  /// **'akurasi'**
  String get accuracy;

  /// No description provided for @slopeDeg.
  ///
  /// In id, this message translates to:
  /// **'Lereng (°)'**
  String get slopeDeg;

  /// No description provided for @weatherAsk.
  ///
  /// In id, this message translates to:
  /// **'Kondisi cuaca sekarang?'**
  String get weatherAsk;

  /// No description provided for @weather.
  ///
  /// In id, this message translates to:
  /// **'Cuaca'**
  String get weather;

  /// No description provided for @tagNo.
  ///
  /// In id, this message translates to:
  /// **'Nomor tag'**
  String get tagNo;

  /// No description provided for @tag.
  ///
  /// In id, this message translates to:
  /// **'Tag'**
  String get tag;

  /// No description provided for @complete.
  ///
  /// In id, this message translates to:
  /// **'Lengkap'**
  String get complete;

  /// No description provided for @incomplete.
  ///
  /// In id, this message translates to:
  /// **'Belum lengkap'**
  String get incomplete;

  /// No description provided for @computeScore.
  ///
  /// In id, this message translates to:
  /// **'Hitung skor'**
  String get computeScore;

  /// No description provided for @relative.
  ///
  /// In id, this message translates to:
  /// **'Relatif'**
  String get relative;

  /// No description provided for @absolute.
  ///
  /// In id, this message translates to:
  /// **'Absolut'**
  String get absolute;

  /// No description provided for @noBaseline.
  ///
  /// In id, this message translates to:
  /// **'Belum ada baseline (periode pertama belum final)'**
  String get noBaseline;

  /// No description provided for @plotScore.
  ///
  /// In id, this message translates to:
  /// **'Skor plot'**
  String get plotScore;

  /// No description provided for @healthClass.
  ///
  /// In id, this message translates to:
  /// **'Kelas'**
  String get healthClass;

  /// No description provided for @weakest.
  ///
  /// In id, this message translates to:
  /// **'Terlemah'**
  String get weakest;

  /// No description provided for @productivity.
  ///
  /// In id, this message translates to:
  /// **'Produktivitas'**
  String get productivity;

  /// No description provided for @damage.
  ///
  /// In id, this message translates to:
  /// **'Kerusakan'**
  String get damage;

  /// No description provided for @crown.
  ///
  /// In id, this message translates to:
  /// **'Tajuk'**
  String get crown;

  /// No description provided for @clsSangatRendah.
  ///
  /// In id, this message translates to:
  /// **'Sangat rendah'**
  String get clsSangatRendah;

  /// No description provided for @clsRendah.
  ///
  /// In id, this message translates to:
  /// **'Rendah'**
  String get clsRendah;

  /// No description provided for @clsSedang.
  ///
  /// In id, this message translates to:
  /// **'Sedang'**
  String get clsSedang;

  /// No description provided for @clsTinggi.
  ///
  /// In id, this message translates to:
  /// **'Tinggi'**
  String get clsTinggi;

  /// No description provided for @clsSangatTinggi.
  ///
  /// In id, this message translates to:
  /// **'Sangat tinggi'**
  String get clsSangatTinggi;

  /// No description provided for @treeTitle.
  ///
  /// In id, this message translates to:
  /// **'Pohon tag {tag}'**
  String treeTitle(String tag);

  /// No description provided for @secIdentity.
  ///
  /// In id, this message translates to:
  /// **'1. Identitas'**
  String get secIdentity;

  /// No description provided for @secSize.
  ///
  /// In id, this message translates to:
  /// **'2. Ukuran'**
  String get secSize;

  /// No description provided for @secDamage.
  ///
  /// In id, this message translates to:
  /// **'3. Kerusakan'**
  String get secDamage;

  /// No description provided for @secCrown.
  ///
  /// In id, this message translates to:
  /// **'4. Tajuk'**
  String get secCrown;

  /// No description provided for @species.
  ///
  /// In id, this message translates to:
  /// **'Jenis'**
  String get species;

  /// No description provided for @speciesOther.
  ///
  /// In id, this message translates to:
  /// **'Lainnya'**
  String get speciesOther;

  /// No description provided for @speciesOtherName.
  ///
  /// In id, this message translates to:
  /// **'Nama jenis lain'**
  String get speciesOtherName;

  /// No description provided for @distanceM.
  ///
  /// In id, this message translates to:
  /// **'Jarak dari pusat PU (m)'**
  String get distanceM;

  /// No description provided for @azimuthDeg.
  ///
  /// In id, this message translates to:
  /// **'Azimut (°)'**
  String get azimuthDeg;

  /// No description provided for @statusAlive.
  ///
  /// In id, this message translates to:
  /// **'Hidup'**
  String get statusAlive;

  /// No description provided for @statusDead.
  ///
  /// In id, this message translates to:
  /// **'Mati'**
  String get statusDead;

  /// No description provided for @statusMissing.
  ///
  /// In id, this message translates to:
  /// **'Hilang'**
  String get statusMissing;

  /// No description provided for @deathCause.
  ///
  /// In id, this message translates to:
  /// **'Penyebab kematian'**
  String get deathCause;

  /// No description provided for @note.
  ///
  /// In id, this message translates to:
  /// **'Catatan'**
  String get note;

  /// No description provided for @modeDiameter.
  ///
  /// In id, this message translates to:
  /// **'Diameter (cm)'**
  String get modeDiameter;

  /// No description provided for @modeCircumference.
  ///
  /// In id, this message translates to:
  /// **'Keliling (cm)'**
  String get modeCircumference;

  /// No description provided for @addStem.
  ///
  /// In id, this message translates to:
  /// **'Tambah batang'**
  String get addStem;

  /// No description provided for @stem.
  ///
  /// In id, this message translates to:
  /// **'Batang {n}'**
  String stem(int n);

  /// No description provided for @heightTotal.
  ///
  /// In id, this message translates to:
  /// **'Tinggi total (m)'**
  String get heightTotal;

  /// No description provided for @crownBase.
  ///
  /// In id, this message translates to:
  /// **'TBBC (m)'**
  String get crownBase;

  /// No description provided for @calcHeight.
  ///
  /// In id, this message translates to:
  /// **'Hitung tinggi total'**
  String get calcHeight;

  /// No description provided for @calcCrownBase.
  ///
  /// In id, this message translates to:
  /// **'Hitung TBBC'**
  String get calcCrownBase;

  /// No description provided for @measurePointInfo.
  ///
  /// In id, this message translates to:
  /// **'DBH = diameter setinggi dada (1,3 m) untuk pohon ≥ 1,3 m. DRC = diameter pangkal batang untuk pohon < 1,3 m. Keduanya dihitung terpisah.'**
  String get measurePointInfo;

  /// No description provided for @missingFields.
  ///
  /// In id, this message translates to:
  /// **'Belum diisi: {fields}'**
  String missingFields(String fields);

  /// No description provided for @fHeight.
  ///
  /// In id, this message translates to:
  /// **'Tinggi total'**
  String get fHeight;

  /// No description provided for @fCrownBase.
  ///
  /// In id, this message translates to:
  /// **'TBBC'**
  String get fCrownBase;

  /// No description provided for @fStems.
  ///
  /// In id, this message translates to:
  /// **'Diameter/keliling'**
  String get fStems;

  /// No description provided for @fDieback.
  ///
  /// In id, this message translates to:
  /// **'Dieback'**
  String get fDieback;

  /// No description provided for @fRadii.
  ///
  /// In id, this message translates to:
  /// **'Jari-jari tajuk'**
  String get fRadii;

  /// No description provided for @fLux.
  ///
  /// In id, this message translates to:
  /// **'Lux'**
  String get fLux;

  /// No description provided for @fDensio.
  ///
  /// In id, this message translates to:
  /// **'Densiometer'**
  String get fDensio;

  /// No description provided for @fDeathCause.
  ///
  /// In id, this message translates to:
  /// **'Penyebab kematian'**
  String get fDeathCause;

  /// No description provided for @clinoTitle.
  ///
  /// In id, this message translates to:
  /// **'Hitung tinggi (klinometer)'**
  String get clinoTitle;

  /// No description provided for @slopeDist.
  ///
  /// In id, this message translates to:
  /// **'Jarak miring (m)'**
  String get slopeDist;

  /// No description provided for @horizDist.
  ///
  /// In id, this message translates to:
  /// **'Jarak datar D (m)'**
  String get horizDist;

  /// No description provided for @angleTop.
  ///
  /// In id, this message translates to:
  /// **'Sudut puncak θa'**
  String get angleTop;

  /// No description provided for @angleBottom.
  ///
  /// In id, this message translates to:
  /// **'Sudut pangkal θb'**
  String get angleBottom;

  /// No description provided for @depression.
  ///
  /// In id, this message translates to:
  /// **'Pangkal di bawah mata (depresi)'**
  String get depression;

  /// No description provided for @usePhone.
  ///
  /// In id, this message translates to:
  /// **'Pakai sensor HP'**
  String get usePhone;

  /// No description provided for @use.
  ///
  /// In id, this message translates to:
  /// **'Pakai'**
  String get use;

  /// No description provided for @clinoAim.
  ///
  /// In id, this message translates to:
  /// **'Bidik lalu kunci'**
  String get clinoAim;

  /// No description provided for @lockTop.
  ///
  /// In id, this message translates to:
  /// **'Kunci puncak'**
  String get lockTop;

  /// No description provided for @lockBottom.
  ///
  /// In id, this message translates to:
  /// **'Kunci pangkal'**
  String get lockBottom;

  /// No description provided for @cameraUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Kamera tidak tersedia — bidik lewat tepi HP'**
  String get cameraUnavailable;

  /// No description provided for @noDamage.
  ///
  /// In id, this message translates to:
  /// **'Tanpa kerusakan (00/0)'**
  String get noDamage;

  /// No description provided for @addDamage.
  ///
  /// In id, this message translates to:
  /// **'Tambah titik kerusakan'**
  String get addDamage;

  /// No description provided for @top3Reminder.
  ///
  /// In id, this message translates to:
  /// **'Catat 3 titik paling parah'**
  String get top3Reminder;

  /// No description provided for @location.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get location;

  /// No description provided for @damageType.
  ///
  /// In id, this message translates to:
  /// **'Tipe kerusakan'**
  String get damageType;

  /// No description provided for @severity.
  ///
  /// In id, this message translates to:
  /// **'Keparahan (%)'**
  String get severity;

  /// No description provided for @threshold.
  ///
  /// In id, this message translates to:
  /// **'ambang {v}%'**
  String threshold(String v);

  /// No description provided for @bCircumference.
  ///
  /// In id, this message translates to:
  /// **'% dari keliling batang'**
  String get bCircumference;

  /// No description provided for @bRoots.
  ///
  /// In id, this message translates to:
  /// **'% dari akar/tunggak'**
  String get bRoots;

  /// No description provided for @bCrown.
  ///
  /// In id, this message translates to:
  /// **'% dari tajuk'**
  String get bCrown;

  /// No description provided for @bBranches.
  ///
  /// In id, this message translates to:
  /// **'% dari cabang'**
  String get bBranches;

  /// No description provided for @bFoliage.
  ///
  /// In id, this message translates to:
  /// **'% dari keseluruhan daun'**
  String get bFoliage;

  /// No description provided for @bFree.
  ///
  /// In id, this message translates to:
  /// **'bebas — jelaskan di catatan'**
  String get bFree;

  /// No description provided for @wBelowThreshold.
  ///
  /// In id, this message translates to:
  /// **'Di bawah ambang — IK titik 0'**
  String get wBelowThreshold;

  /// No description provided for @wBelowMinDiameter.
  ///
  /// In id, this message translates to:
  /// **'Di bawah diameter minimum metode: tidak ikut dihitung'**
  String get wBelowMinDiameter;

  /// No description provided for @wOddPair.
  ///
  /// In id, this message translates to:
  /// **'Kombinasi lokasi–tipe tidak lazim, periksa lagi'**
  String get wOddPair;

  /// No description provided for @wNoteRequired.
  ///
  /// In id, this message translates to:
  /// **'Kode 31 wajib catatan'**
  String get wNoteRequired;

  /// No description provided for @wPhotoNeeded.
  ///
  /// In id, this message translates to:
  /// **'Dekat ambang / ragu — ambil foto'**
  String get wPhotoNeeded;

  /// No description provided for @wLuxGap.
  ///
  /// In id, this message translates to:
  /// **'Jeda bacaan lux luar & bawah terlalu lama'**
  String get wLuxGap;

  /// No description provided for @wNote999.
  ///
  /// In id, this message translates to:
  /// **'Kode 999 wajib catatan'**
  String get wNote999;

  /// No description provided for @errorPrefix.
  ///
  /// In id, this message translates to:
  /// **'Kesalahan: {msg}'**
  String errorPrefix(String msg);

  /// No description provided for @ikPoint.
  ///
  /// In id, this message translates to:
  /// **'IK titik {v}'**
  String ikPoint(String v);

  /// No description provided for @ikTree.
  ///
  /// In id, this message translates to:
  /// **'IK pohon {v}'**
  String ikTree(String v);

  /// No description provided for @photo.
  ///
  /// In id, this message translates to:
  /// **'Foto'**
  String get photo;

  /// No description provided for @doubtful.
  ///
  /// In id, this message translates to:
  /// **'Ragu'**
  String get doubtful;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @luxOutside.
  ///
  /// In id, this message translates to:
  /// **'Lux luar tajuk'**
  String get luxOutside;

  /// No description provided for @luxUnder.
  ///
  /// In id, this message translates to:
  /// **'Lux bawah tajuk'**
  String get luxUnder;

  /// No description provided for @readSensor.
  ///
  /// In id, this message translates to:
  /// **'Baca sensor HP'**
  String get readSensor;

  /// No description provided for @sensorUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Sensor cahaya HP tidak tersedia'**
  String get sensorUnavailable;

  /// No description provided for @densioSpots.
  ///
  /// In id, this message translates to:
  /// **'Titik terang densiometer'**
  String get densioSpots;

  /// No description provided for @densioGrid25.
  ///
  /// In id, this message translates to:
  /// **'Kisi 25 kotak'**
  String get densioGrid25;

  /// No description provided for @dieback.
  ///
  /// In id, this message translates to:
  /// **'Dieback (%)'**
  String get dieback;

  /// No description provided for @radiusN.
  ///
  /// In id, this message translates to:
  /// **'Jari-jari U (m)'**
  String get radiusN;

  /// No description provided for @radiusE.
  ///
  /// In id, this message translates to:
  /// **'Jari-jari T (m)'**
  String get radiusE;

  /// No description provided for @radiusS.
  ///
  /// In id, this message translates to:
  /// **'Jari-jari S (m)'**
  String get radiusS;

  /// No description provided for @radiusW.
  ///
  /// In id, this message translates to:
  /// **'Jari-jari B (m)'**
  String get radiusW;

  /// No description provided for @lcr.
  ///
  /// In id, this message translates to:
  /// **'Nisbah tajuk hidup'**
  String get lcr;

  /// No description provided for @transparency.
  ///
  /// In id, this message translates to:
  /// **'Transparansi'**
  String get transparency;

  /// No description provided for @density.
  ///
  /// In id, this message translates to:
  /// **'Kerapatan'**
  String get density;

  /// No description provided for @crownDiameter.
  ///
  /// In id, this message translates to:
  /// **'Diameter tajuk'**
  String get crownDiameter;

  /// No description provided for @crownClasses.
  ///
  /// In id, this message translates to:
  /// **'Kelas tajuk'**
  String get crownClasses;

  /// No description provided for @deleteTree.
  ///
  /// In id, this message translates to:
  /// **'Hapus pohon'**
  String get deleteTree;

  /// No description provided for @deleteTreeConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus pohon ini beserta batang dan titik kerusakannya?'**
  String get deleteTreeConfirm;

  /// No description provided for @report.
  ///
  /// In id, this message translates to:
  /// **'Laporan'**
  String get report;

  /// No description provided for @reportTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan & ekspor'**
  String get reportTitle;

  /// No description provided for @exportPdf.
  ///
  /// In id, this message translates to:
  /// **'Laporan PDF'**
  String get exportPdf;

  /// No description provided for @exportXlsx.
  ///
  /// In id, this message translates to:
  /// **'Excel (XLSX)'**
  String get exportXlsx;

  /// No description provided for @exportCsv.
  ///
  /// In id, this message translates to:
  /// **'CSV (ZIP)'**
  String get exportCsv;

  /// No description provided for @exportShp.
  ///
  /// In id, this message translates to:
  /// **'Shapefile (ZIP, WGS84)'**
  String get exportShp;

  /// No description provided for @exportPackage.
  ///
  /// In id, this message translates to:
  /// **'Paket data (.fhmt)'**
  String get exportPackage;

  /// No description provided for @exportPackageHint.
  ///
  /// In id, this message translates to:
  /// **'Cadangan / gabung dengan HP lain'**
  String get exportPackageHint;

  /// No description provided for @importPackage.
  ///
  /// In id, this message translates to:
  /// **'Impor paket'**
  String get importPackage;

  /// No description provided for @importDone.
  ///
  /// In id, this message translates to:
  /// **'Impor selesai: {added} ditambah, {updated} diperbarui, {skipped} dilewati'**
  String importDone(int added, int updated, int skipped);

  /// No description provided for @conflictTitle.
  ///
  /// In id, this message translates to:
  /// **'Bentrok: tag {tag}'**
  String conflictTitle(String tag);

  /// No description provided for @conflictBody.
  ///
  /// In id, this message translates to:
  /// **'Tag ini sudah ada di PU yang sama dengan data berbeda. Pilih versi yang dipakai.'**
  String get conflictBody;

  /// No description provided for @keepIncoming.
  ///
  /// In id, this message translates to:
  /// **'Pakai versi paket'**
  String get keepIncoming;

  /// No description provided for @keepLocal.
  ///
  /// In id, this message translates to:
  /// **'Pertahankan versi HP ini'**
  String get keepLocal;

  /// No description provided for @notPackage.
  ///
  /// In id, this message translates to:
  /// **'Berkas bukan paket FHM Tagger'**
  String get notPackage;

  /// No description provided for @preparing.
  ///
  /// In id, this message translates to:
  /// **'Menyiapkan berkas…'**
  String get preparing;

  /// No description provided for @map.
  ///
  /// In id, this message translates to:
  /// **'Peta'**
  String get map;

  /// No description provided for @noGpsPu.
  ///
  /// In id, this message translates to:
  /// **'Belum ada PU dengan koordinat GPS di plot ini.'**
  String get noGpsPu;

  /// No description provided for @death001.
  ///
  /// In id, this message translates to:
  /// **'mati sejak awal'**
  String get death001;

  /// No description provided for @death100.
  ///
  /// In id, this message translates to:
  /// **'serangga'**
  String get death100;

  /// No description provided for @death200.
  ///
  /// In id, this message translates to:
  /// **'penyakit'**
  String get death200;

  /// No description provided for @death300.
  ///
  /// In id, this message translates to:
  /// **'api'**
  String get death300;

  /// No description provided for @death400.
  ///
  /// In id, this message translates to:
  /// **'hewan'**
  String get death400;

  /// No description provided for @death500.
  ///
  /// In id, this message translates to:
  /// **'cuaca'**
  String get death500;

  /// No description provided for @death600.
  ///
  /// In id, this message translates to:
  /// **'kompetisi'**
  String get death600;

  /// No description provided for @death700.
  ///
  /// In id, this message translates to:
  /// **'manusia/penebangan'**
  String get death700;

  /// No description provided for @death800.
  ///
  /// In id, this message translates to:
  /// **'tidak diketahui'**
  String get death800;

  /// No description provided for @death999.
  ///
  /// In id, this message translates to:
  /// **'lainnya'**
  String get death999;

  /// No description provided for @loc1.
  ///
  /// In id, this message translates to:
  /// **'Akar terbuka & tunggak'**
  String get loc1;

  /// No description provided for @loc2.
  ///
  /// In id, this message translates to:
  /// **'Akar & batang bawah'**
  String get loc2;

  /// No description provided for @loc3.
  ///
  /// In id, this message translates to:
  /// **'Batang bagian bawah'**
  String get loc3;

  /// No description provided for @loc4.
  ///
  /// In id, this message translates to:
  /// **'Batang bawah & atas'**
  String get loc4;

  /// No description provided for @loc5.
  ///
  /// In id, this message translates to:
  /// **'Batang bagian atas'**
  String get loc5;

  /// No description provided for @loc6.
  ///
  /// In id, this message translates to:
  /// **'Batang di dalam tajuk'**
  String get loc6;

  /// No description provided for @loc7.
  ///
  /// In id, this message translates to:
  /// **'Cabang'**
  String get loc7;

  /// No description provided for @loc8.
  ///
  /// In id, this message translates to:
  /// **'Pucuk & tunas'**
  String get loc8;

  /// No description provided for @loc9.
  ///
  /// In id, this message translates to:
  /// **'Daun'**
  String get loc9;

  /// No description provided for @invalidNumber.
  ///
  /// In id, this message translates to:
  /// **'Angka tidak valid'**
  String get invalidNumber;

  /// No description provided for @intRequired.
  ///
  /// In id, this message translates to:
  /// **'Harus bilangan bulat'**
  String get intRequired;

  /// No description provided for @saveNext.
  ///
  /// In id, this message translates to:
  /// **'Simpan & pohon berikutnya'**
  String get saveNext;

  /// No description provided for @guide.
  ///
  /// In id, this message translates to:
  /// **'Panduan'**
  String get guide;

  /// No description provided for @total.
  ///
  /// In id, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @waitingGps.
  ///
  /// In id, this message translates to:
  /// **'Menunggu GPS…'**
  String get waitingGps;

  /// No description provided for @conflictWhere.
  ///
  /// In id, this message translates to:
  /// **'Plot {plot} · PU {pu}'**
  String conflictWhere(String plot, String pu);

  /// No description provided for @conflictVersion.
  ///
  /// In id, this message translates to:
  /// **'{label}: {observer}, diubah {time}'**
  String conflictVersion(String label, String observer, String time);

  /// No description provided for @versionLocal.
  ///
  /// In id, this message translates to:
  /// **'HP ini'**
  String get versionLocal;

  /// No description provided for @versionIncoming.
  ///
  /// In id, this message translates to:
  /// **'Paket'**
  String get versionIncoming;

  /// No description provided for @importing.
  ///
  /// In id, this message translates to:
  /// **'Mengimpor paket…'**
  String get importing;

  /// No description provided for @importFailed.
  ///
  /// In id, this message translates to:
  /// **'Impor gagal: {reason}'**
  String importFailed(String reason);
}

class _LDelegate extends LocalizationsDelegate<L> {
  const _LDelegate();

  @override
  Future<L> load(Locale locale) {
    return SynchronousFuture<L>(lookupL(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['id'].contains(locale.languageCode);

  @override
  bool shouldReload(_LDelegate old) => false;
}

L lookupL(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'id':
      return LId();
  }

  throw FlutterError(
    'L.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
