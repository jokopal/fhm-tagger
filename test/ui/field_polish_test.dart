import 'package:fhm_tagger/ui/guide_page.dart';
import 'package:fhm_tagger/ui/tree_form_page.dart';
import 'package:fhm_tagger/ui/widgets/fields.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void tall(WidgetTester t) {
  t.view.physicalSize = const Size(900, 8000);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
}

Future<(String, String)> seedTree(WidgetTester t, {String tag = '1'}) => seed(t, (r) async {
      final p = await r.createProject(name: 'Uji');
      final pu = await r.createPu(await r.createPlot(await r.createPeriod(p, 'S1'), 'Mawar'), '1');
      await r.addWeather(pu, 'cerah');
      return (pu, await r.createMeasurement(pu, tag));
    });

void main() {
  testWidgets('death cause labels shown', (t) async {
    tall(t);
    await pumpApp(t);
    final (_, m) = await seedTree(t);
    await repoOf(t).setField('measurements', m, 'status', 'dead');
    await openPage(t, TreeFormPage(measurementId: m));
    await t.tap(find.text('Penyebab kematian'));
    await t.pumpAndSettle();
    expect(find.text('600 – kompetisi').last, findsOneWidget);
    expect(find.text('700 – manusia/penebangan').last, findsOneWidget);
  });

  testWidgets('save and next opens next tag', (t) async {
    tall(t);
    final db = await pumpApp(t);
    final (_, m) = await seedTree(t, tag: '5');
    await openPage(t, TreeFormPage(measurementId: m));
    await t.tap(find.text('Simpan & pohon berikutnya'));
    await t.pumpAndSettle();
    final tags = (await db.select(db.measurements).get()).map((e) => e.tagNo).toSet();
    expect(tags, {'5', '6'});
    expect(find.text('Pohon tag 6'), findsOneWidget);
  });

  testWidgets('integer field rejects decimal', (t) async {
    tall(t);
    final db = await pumpApp(t);
    final (_, m) = await seedTree(t);
    await openPage(t, Scaffold(body: AutoField(table: 'measurements', rowId: m, column: 'densio_spots', label: 'n', integer: true)));
    await t.enterText(find.byType(TextField), '2,5');
    await t.pumpAndSettle();
    expect(find.text('Harus bilangan bulat'), findsOneWidget);
    expect((await db.select(db.measurements).getSingle()).densioSpots, isNull);
    await t.enterText(find.byType(TextField), '12');
    await t.pumpAndSettle();
    expect((await db.select(db.measurements).getSingle()).densioSpots, 12);
  });

  testWidgets('guide lists 17 damage codes', (t) async {
    tall(t);
    await pumpApp(t);
    await openPage(t, const GuidePage());
    expect(find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key as ValueKey<String>).value.startsWith('dmg-')), findsNWidgets(17));
    expect(find.textContaining('Forest Health Monitoring'), findsWidgets);
  });

  testWidgets('species other stays selected when name cleared', (t) async {
    tall(t);
    final db = await pumpApp(t);
    final (_, m) = await seedTree(t);
    await openPage(t, TreeFormPage(measurementId: m));
    await t.tap(find.text('Jenis'));
    await t.pumpAndSettle();
    await t.tap(find.text('Lainnya').last);
    await t.pumpAndSettle();
    final f = find.widgetWithText(TextField, 'Nama jenis lain');
    await t.enterText(f, 'Jabon');
    await t.pump();
    await t.enterText(f, '');
    await t.pumpAndSettle();
    expect(f, findsOneWidget);
    expect((await db.select(db.measurements).getSingle()).speciesOther, '');
  });
}
