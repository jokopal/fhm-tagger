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
