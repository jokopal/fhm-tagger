import 'package:fhm_tagger/ui/tree_form_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<String> seedTree(WidgetTester t) async {
  final (_, pu) = await seedPlot(t, withPu: true);
  return seed(t, (r) => r.createMeasurement(pu!, '1'));
}

Finder field(String label) => find.widgetWithText(TextField, label);

void main() {
  testWidgets('typing diameter shows LBDS live', (t) async {
    await pumpApp(t);
    final m = await seedTree(t);
    await openPage(t, TreeFormPage(measurementId: m));
    await t.enterText(field('Tinggi total (m)'), '7');
    await t.pumpAndSettle();
    await t.tap(find.text('Tambah batang'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText).last, '15');
    await t.tap(find.text('Simpan'));
    await t.pumpAndSettle();
    expect(find.textContaining('176,71 cm²'), findsOneWidget);
    expect(find.textContaining('DBH'), findsWidgets);
    await t.enterText(field('Tinggi total (m)'), '1,2');
    await t.pumpAndSettle();
    expect(find.textContaining('DRC'), findsWidgets);
  });

  testWidgets('dead status hides measurements and requires cause', (t) async {
    final db = await pumpApp(t);
    final m = await seedTree(t);
    await openPage(t, TreeFormPage(measurementId: m));
    expect(field('Tinggi total (m)'), findsOneWidget);
    await t.tap(find.text('Mati'));
    await t.pumpAndSettle();
    expect(field('Tinggi total (m)'), findsNothing);
    expect(find.textContaining('Penyebab kematian'), findsWidgets);
    expect((await db.select(db.measurements).getSingle()).status, 'dead');
  });

  testWidgets('clinometer manual entry computes height', (t) async {
    final db = await pumpApp(t);
    final m = await seedTree(t);
    await openPage(t, TreeFormPage(measurementId: m));
    await t.tap(find.byTooltip('Hitung tinggi total'));
    await t.pumpAndSettle();
    await t.tap(find.text('%'));
    await t.enterText(field('Jarak datar D (m)'), '10');
    await t.pump();
    await t.enterText(field('Sudut puncak θa'), '60');
    await t.pump();
    await t.enterText(field('Sudut pangkal θb'), '10');
    await t.pumpAndSettle();
    expect(find.textContaining('7,00 m'), findsOneWidget);
    await t.tap(find.text('Pakai'));
    await t.pumpAndSettle();
    expect((await db.select(db.measurements).getSingle()).heightM, closeTo(7, 1e-9));
    expect((await db.select(db.measurements).getSingle()).heightMethod, 'klinometer manual');
  });

  testWidgets('slope distance corrected', (t) async {
    await pumpApp(t);
    final m = await seedTree(t);
    await openPage(t, TreeFormPage(measurementId: m));
    await t.tap(find.byTooltip('Hitung tinggi total'));
    await t.pumpAndSettle();
    await t.enterText(field('Jarak miring (m)'), '10,5');
    await t.pump();
    await t.enterText(field('Lereng (°)'), '15');
    await t.pumpAndSettle();
    expect(find.textContaining('D = 10,14 m'), findsOneWidget);
  });
}
