import 'dart:io';

import 'package:drift/native.dart';
import 'package:fhm_tagger/app.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/io/app_io.dart';
import 'package:fhm_tagger/sensors/gps.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeLocation implements LocationSource {
  final ({double lat, double lon, double accuracyM})? value;
  FakeLocation([this.value]);
  @override
  Future<({double lat, double lon, double accuracyM})?> current() async => value;
}

/// Pasang aplikasi dengan DB memori. [observer] null = belum ada profil.
/// Berkas yang dibagikan aplikasi selama test.
final shared = <String>[];

/// Isi yang dikembalikan pemilih berkas palsu.
List<int>? pickedBytes;

Future<AppDb> pumpApp(WidgetTester t, {String? observer = 'A', LocationSource? location}) async {
  shared.clear();
  pickedBytes = null;
  final tmp = Directory.systemTemp.createTempSync('fhmui').path;
  SharedPreferences.setMockInitialValues({'observer': ?observer});
  final db = AppDb(NativeDatabase.memory());
  final profile = await Profile.load();
  await t.pumpWidget(FhmApp(
    db: db,
    profile: profile,
    location: location ?? FakeLocation(),
    io: AppIo(
      share: (paths, _) async => shared.addAll(paths),
      pickFile: () async => pickedBytes,
      tempDir: () async => tmp,
      photoDir: () async => '$tmp/photos',
    ),
  ));
  await t.pumpAndSettle();
  addTearDown(() async {
    await t.pumpWidget(const SizedBox.shrink());
    await t.pump(const Duration(seconds: 1));
    await t.runAsync(() => db.close());
  });
  return db;
}

Repo repoOf(WidgetTester t) => AppScope.of(t.element(find.byType(Scaffold).first)).repo;

/// Isi DB lewat Repo aplikasi.
Future<T> seed<T>(WidgetTester t, Future<T> Function(Repo r) f) => f(repoOf(t));

Future<void> openPage(WidgetTester t, Widget page) async {
  Navigator.of(t.element(find.byType(Scaffold).first)).push(MaterialPageRoute(builder: (_) => page));
  await t.pumpAndSettle();
}

/// Proyek → periode → plot 'Mawar' (+ PU '1' bila [withPu]).
Future<(String plot, String? pu)> seedPlot(WidgetTester t, {bool withPu = false}) => seed(t, (r) async {
      final p = await r.createProject(name: 'Uji');
      final pl = await r.createPlot(await r.createPeriod(p, 'S1'), 'Mawar');
      return (pl, withPu ? await r.createPu(pl, '1') : null);
    });
