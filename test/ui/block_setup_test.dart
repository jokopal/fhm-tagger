import 'dart:convert';

import 'package:fhm_tagger/core/geo.dart';
import 'package:fhm_tagger/ui/block_setup_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('import kml, preview count and intensity, create plots', (t) async {
    t.view.physicalSize = const Size(900, 2000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final db = await pumpApp(t);
    final (plot, _) = await seedPlot(t);
    const sw = (-3.5, 122.1);
    final lon = offsetPosition(sw.$1, sw.$2, 128, 90).$2, lat = offsetPosition(sw.$1, sw.$2, 128, 0).$1;
    final kml = '<kml><Placemark><Polygon><outerBoundaryIs><LinearRing><coordinates>'
        '${sw.$2},${sw.$1} $lon,${sw.$1} $lon,$lat ${sw.$2},$lat ${sw.$2},${sw.$1}'
        '</coordinates></LinearRing></outerBoundaryIs></Polygon></Placemark></kml>';

    await openPage(t, BlockSetupPage(plotId: plot));
    pickedBytes = utf8.encode(kml);
    await t.tap(find.text('Impor KML/GeoJSON'));
    await t.pumpAndSettle();
    expect(find.textContaining('16 plot'), findsOneWidget);
    expect(find.textContaining('IS 16,4%'), findsOneWidget);

    await t.enterText(find.widgetWithText(TextField, 'Jarak antar-transek a (m)'), '50');
    await t.enterText(find.widgetWithText(TextField, 'Jarak antarplot b (m)'), '50');
    await t.pumpAndSettle();
    expect(find.textContaining('di bawah 10%'), findsOneWidget);
    await t.enterText(find.widgetWithText(TextField, 'Jarak antar-transek a (m)'), '32');
    await t.enterText(find.widgetWithText(TextField, 'Jarak antarplot b (m)'), '32');
    await t.pumpAndSettle();
    await t.tap(find.text('Buat plot'));
    await t.pumpAndSettle();
    expect((await db.select(db.pus).get()).length, 16);
  });
}
