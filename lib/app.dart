import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/db.dart';
import 'data/repo.dart';
import 'io/app_io.dart';
import 'ui/theme.dart';
import 'l10n/gen/app_localizations.dart';
import 'sensors/gps.dart';
import 'ui/home_page.dart';
import 'ui/profile_page.dart';

/// Nama pengamat yang tersimpan di HP.
class Profile extends ValueNotifier<String?> {
  final SharedPreferences _prefs;
  Profile._(this._prefs) : super(_prefs.getString('observer'));

  static Future<Profile> load() async => Profile._(await SharedPreferences.getInstance());

  Future<void> save(String name) async {
    await _prefs.setString('observer', name.trim());
    value = name.trim();
  }
}

class AppScope extends InheritedWidget {
  final AppDb db;
  final Repo repo;
  final Profile profile;
  final LocationSource location;
  final AppIo io;

  const AppScope({super.key, required this.db, required this.repo, required this.profile, required this.location, required this.io, required super.child});

  static AppScope of(BuildContext c) => c.dependOnInheritedWidgetOfExactType<AppScope>()!;

  @override
  bool updateShouldNotify(AppScope old) => db != old.db || location != old.location;
}

class FhmApp extends StatefulWidget {
  final AppDb db;
  final Profile profile;
  final LocationSource location;
  final AppIo? io;
  const FhmApp({super.key, required this.db, required this.profile, required this.location, this.io});

  @override
  State<FhmApp> createState() => _FhmAppState();
}

class _FhmAppState extends State<FhmApp> {
  late final repo = Repo(widget.db, observer: () => widget.profile.value ?? '');

  @override
  void initState() {
    super.initState();
    repo.upgradeData();
  }

  @override
  Widget build(BuildContext context) => AppScope(
        db: widget.db,
        repo: repo,
        profile: widget.profile,
        location: widget.location,
        io: widget.io ?? AppIo.platform(),
        child: MaterialApp(
          onGenerateTitle: (c) => L.of(c).appTitle,
          theme: fhmTheme(),
          locale: const Locale('id'),
          supportedLocales: L.supportedLocales,
          localizationsDelegates: const [L.delegate, ...GlobalMaterialLocalizations.delegates],
          home: ValueListenableBuilder(
            valueListenable: widget.profile,
            builder: (_, name, _) => (name == null || name.isEmpty) ? const ProfilePage() : const HomePage(),
          ),
        ),
      );
}
