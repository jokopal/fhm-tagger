import 'dart:typed_data';

import 'package:fhm_tagger/core/scoring.dart';
import 'package:fhm_tagger/ui/map_page.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// PNG 1×1 transparan: tanpa jaringan di test.
final _png = Uint8List.fromList([
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01,
  0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x44, 0x41,
  0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

class NoTiles extends TileProvider {
  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) => MemoryImage(_png);
}

void main() {
  testWidgets('map shows one marker per pu with gps', (t) async {
    t.view.physicalSize = const Size(900, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await pumpApp(t);
    final plot = await seed(t, (r) async {
      final p = await r.createProject(name: 'Uji');
      final pl = await r.createPlot(await r.createPeriod(p, 'S1'), 'Mawar');
      await r.createPu(pl, '1', lat: -3.5, lon: 122.1, accuracyM: 4);
      await r.createPu(pl, '2', lat: -3.5005, lon: 122.1005, accuracyM: 4);
      await r.createPu(pl, '3');
      return pl;
    });
    await openPage(t, MapPage(plotId: plot, tiles: NoTiles()));
    await t.pump(const Duration(seconds: 1));
    expect(find.byKey(const ValueKey('pu-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('pu-2')), findsOneWidget);
    expect(find.byKey(const ValueKey('pu-3')), findsNothing);
    expect(find.byType(Scalebar), findsOneWidget);
  });

  test('classColor distinct per class', () {
    final cs = [...HealthClass.values, null].map(classColor).toSet();
    expect(cs.length, HealthClass.values.length + 1);
  });

  testWidgets('map opens on user position when no pu has gps', (t) async {
    t.view.physicalSize = const Size(900, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await pumpApp(t, location: FakeLocation((lat: -3.5, lon: 122.1, accuracyM: 5)));
    final plot = await seed(t, (r) async {
      final p = await r.createProject(name: 'Uji');
      final pl = await r.createPlot(await r.createPeriod(p, 'S1'), 'Mawar');
      await r.createPu(pl, '1');
      return pl;
    });
    await openPage(t, MapPage(plotId: plot, tiles: NoTiles()));
    await t.pump(const Duration(seconds: 1));
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.byKey(const ValueKey('me')), findsOneWidget);
  });
}
