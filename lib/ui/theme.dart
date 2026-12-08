import 'package:material_ui/material_ui.dart';

/// Identitas visual v2 "tally sheet" (Penpot: FHM Tagger › v2 Tallysheet).
/// Latar kertas + tinta gelap untuk layar di bawah matahari; sudut kecil seperti formulir lapangan.
abstract final class Fhm {
  static const forest = Color(0xFF1F4D2B);
  static const forestTint = Color(0xFFE3EADF);
  static const laterite = Color(0xFFA0401C);
  static const lateriteTint = Color(0xFFF3E1D6);
  static const tape = Color(0xFFFF6B2C);
  static const aluminium = Color(0xFFC9CDD0);
  static const paper = Color(0xFFF4F1E8);
  static const sheet = Color(0xFFFBF9F3);
  static const ink = Color(0xFF1C1F1A);
  static const pencil = Color(0xFF5A5548);
  static const rule = Color(0xFFCFC8B6);

  static const head = 'Barlow Semi Condensed';
  static const body = 'Atkinson Hyperlegible';
  static const mono = 'IBM Plex Mono';

  /// Angka ukur, kode, nomor tag: digit sama lebar.
  static const monoStyle = TextStyle(fontFamily: mono);
}

ThemeData fhmTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: Fhm.forest,
    onPrimary: Colors.white,
    primaryContainer: Fhm.forestTint,
    onPrimaryContainer: Fhm.forest,
    secondary: Fhm.laterite,
    onSecondary: Colors.white,
    secondaryContainer: Fhm.lateriteTint,
    onSecondaryContainer: Fhm.laterite,
    tertiary: Fhm.tape,
    onTertiary: Fhm.ink,
    error: Color(0xFFB3261E),
    onError: Colors.white,
    errorContainer: Fhm.lateriteTint,
    onErrorContainer: Fhm.laterite,
    surface: Fhm.paper,
    onSurface: Fhm.ink,
    onSurfaceVariant: Fhm.pencil,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Fhm.sheet,
    surfaceContainer: Fhm.sheet,
    surfaceContainerHigh: Fhm.sheet,
    surfaceContainerHighest: Color(0xFFEDE8DA),
    outline: Fhm.pencil,
    outlineVariant: Fhm.rule,
  );
  final base = ThemeData(colorScheme: scheme, fontFamily: Fhm.body, useMaterial3: true);
  TextStyle h(TextStyle? s, FontWeight w) => (s ?? const TextStyle()).copyWith(fontFamily: Fhm.head, fontWeight: w, color: Fhm.ink);
  final tt = base.textTheme;
  final text = tt.copyWith(
    displaySmall: h(tt.displaySmall, FontWeight.w700),
    headlineMedium: h(tt.headlineMedium, FontWeight.w700),
    headlineSmall: h(tt.headlineSmall, FontWeight.w700),
    titleLarge: h(tt.titleLarge, FontWeight.w700),
    titleMedium: h(tt.titleMedium, FontWeight.w700).copyWith(fontSize: 18, letterSpacing: 0.3),
    titleSmall: h(tt.titleSmall, FontWeight.w600),
    labelLarge: h(tt.labelLarge, FontWeight.w600).copyWith(fontSize: 16, letterSpacing: 0.4),
  );
  const corner = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4)));
  const minTap = Size(64, 48);
  return base.copyWith(
    scaffoldBackgroundColor: Fhm.paper,
    textTheme: text,
    appBarTheme: AppBarTheme(
      backgroundColor: Fhm.paper,
      foregroundColor: Fhm.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: text.titleLarge?.copyWith(fontSize: 22),
      shape: const Border(bottom: BorderSide(color: Fhm.ink, width: 2)),
    ),
    cardTheme: const CardThemeData(
      color: Fhm.sheet,
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4)), side: BorderSide(color: Fhm.rule)),
    ),
    dividerTheme: const DividerThemeData(color: Fhm.rule, thickness: 1, space: 1),
    listTileTheme: const ListTileThemeData(iconColor: Fhm.pencil, minVerticalPadding: 10),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Fhm.sheet,
      labelStyle: TextStyle(color: Fhm.pencil),
      floatingLabelStyle: TextStyle(color: Fhm.forest, fontWeight: FontWeight.w700),
      border: UnderlineInputBorder(borderSide: BorderSide(color: Fhm.rule)),
      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Fhm.rule)),
      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Fhm.forest, width: 2)),
      errorBorder: UnderlineInputBorder(borderSide: BorderSide(color: Fhm.laterite, width: 2)),
    ),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(shape: corner, minimumSize: minTap, backgroundColor: Fhm.forest)),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(shape: corner, minimumSize: minTap, foregroundColor: Fhm.ink, side: const BorderSide(color: Fhm.ink, width: 1.5))),
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(shape: corner, minimumSize: minTap, foregroundColor: Fhm.forest)),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Fhm.forest, foregroundColor: Colors.white, shape: corner, elevation: 1),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        shape: const WidgetStatePropertyAll(corner),
        minimumSize: const WidgetStatePropertyAll(minTap),
        side: const WidgetStatePropertyAll(BorderSide(color: Fhm.ink)),
        backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Fhm.forest : Fhm.sheet),
        foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Colors.white : Fhm.ink),
      ),
    ),
    chipTheme: const ChipThemeData(shape: corner, backgroundColor: Fhm.sheet, side: BorderSide(color: Fhm.rule)),
    dialogTheme: const DialogThemeData(backgroundColor: Fhm.paper, shape: corner),
    snackBarTheme: const SnackBarThemeData(backgroundColor: Fhm.ink, behavior: SnackBarBehavior.floating, shape: corner),
    dataTableTheme: const DataTableThemeData(
      headingRowColor: WidgetStatePropertyAll(Fhm.ink),
      headingTextStyle: TextStyle(fontFamily: Fhm.head, fontWeight: FontWeight.w600, color: Fhm.paper, letterSpacing: 0.6),
      dataTextStyle: TextStyle(fontFamily: Fhm.mono, color: Fhm.ink),
      dividerThickness: 1,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: Fhm.forest),
  );
}
