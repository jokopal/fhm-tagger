import 'package:fhm_tagger/ui/plot_page.dart';
import 'package:fhm_tagger/ui/pu_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  testWidgets('pu saves without gps when location fails', (t) async {
    final db = await pumpApp(t, location: FakeLocation(null));
    final (plot, _) = await seedPlot(t);
    await openPage(t, PlotPage(plotId: plot));
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), '1');
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    final pu = (await db.select(db.pus).get()).single;
    expect(pu.lat, isNull);
    expect(pu.observer, 'A');
    expect(find.text('GPS tidak tersedia — PU tersimpan tanpa koordinat'), findsOneWidget);
  });

  testWidgets('gps coordinates stored when available', (t) async {
    final db = await pumpApp(t, location: FakeLocation((lat: -3.5, lon: 122.1, accuracyM: 4)));
    final (plot, _) = await seedPlot(t);
    await openPage(t, PlotPage(plotId: plot));
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), '1');
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    final pu = (await db.select(db.pus).get()).single;
    expect(pu.lat, -3.5);
    expect(pu.accuracyM, 4);
  });

  testWidgets('weather prompt when stale', (t) async {
    final db = await pumpApp(t);
    final (_, pu) = await seedPlot(t, withPu: true);
    await openPage(t, PuPage(puId: pu!));
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    expect(find.text('Kondisi cuaca sekarang?'), findsOneWidget);
    await t.tap(find.text('cerah'));
    await t.pumpAndSettle();
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    expect((await db.select(db.weatherLogs).get()).length, 1);
    expect((await db.select(db.measurements).get()).single.tagNo, '1');
  });

  testWidgets('finish pu blocked lists incomplete tags', (t) async {
    final db = await pumpApp(t);
    final (_, pu) = await seedPlot(t, withPu: true);
    await seed(t, (r) => r.createMeasurement(pu!, '7'));
    await openPage(t, PuPage(puId: pu!));
    expect(find.textContaining('Tag 7'), findsOneWidget);
    await t.tap(find.text('Tandai selesai'));
    await t.pumpAndSettle();
    expect(find.textContaining('tag 7'), findsOneWidget);
    expect((await db.select(db.pus).get()).single.finished, isFalse);
  });
}
