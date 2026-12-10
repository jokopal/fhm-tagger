import 'package:fhm_tagger/ui/period_page.dart';
import 'package:fhm_tagger/ui/tree_form_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('fhm period page creates a cluster with four subplots', (t) async {
    final db = await pumpApp(t, location: FakeLocation((lat: -3.5, lon: 122.1, accuracyM: 4)));
    final period = await seed(t, (r) async => r.createPeriod(await r.createProject(name: 'Uji', method: 'fhm'), 'S1'));
    await openPage(t, PeriodPage(periodId: period));
    expect(find.text('Klaster'), findsOneWidget);
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), 'K1');
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    expect((await db.select(db.pus).get()).length, 4);
    expect(find.text('K1'), findsOneWidget);
    await t.tap(find.text('K1'));
    await t.pumpAndSettle();
    expect(find.text('Klaster K1'), findsOneWidget);
    expect(find.text('Subplot 4'), findsOneWidget);
  });

  testWidgets('reklamasi shows block, point choice and radius warning', (t) async {
    t.view.physicalSize = const Size(900, 2400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final db = await pumpApp(t);
    final (period, tree) = await seed(t, (r) async {
      final pe = await r.createPeriod(await r.createProject(name: 'Uji'), 'S1');
      final pu = await r.createPu(await r.createPlot(pe, 'B1'), '1');
      final m = await r.createMeasurement(pu, '1');
      await r.setField('measurements', m, 'height_m', 3.0);
      await r.setField('measurements', m, 'distance_m', 8.0);
      await r.addStem(m, 5);
      return (pe, m);
    });
    await openPage(t, PeriodPage(periodId: period));
    expect(find.text('Blok'), findsOneWidget);
    await openPage(t, TreeFormPage(measurementId: tree));
    expect(find.text('Jarak melebihi jari-jari plot (7,32 m)'), findsOneWidget);
    await t.tap(find.text('Pangkal'));
    await t.pumpAndSettle();
    expect((await db.select(db.measurements).get()).single.measurePoint, 'drc');
    expect(find.textContaining('DRC 5 cm'), findsOneWidget);
  });
}
