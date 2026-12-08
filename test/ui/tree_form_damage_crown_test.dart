import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/ui/tree_form_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<String> openTree(WidgetTester t, [Future<void> Function(Repo r, String m)? fill]) async {
  t.view.physicalSize = const Size(900, 4000);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  await pumpApp(t);
  final (_, pu) = await seedPlot(t, withPu: true);
  final m = await seed(t, (r) => r.createMeasurement(pu!, '1'));
  if (fill != null) await seed(t, (r) => fill(r, m));
  await openPage(t, TreeFormPage(measurementId: m));
  return m;
}

void main() {
  testWidgets('damage below threshold shows warning but keeps point', (t) async {
    await openTree(t, (r, m) => r.addDamagePoint(m, location: 3, typeCode: '01', severity: 15).then((_) {}));
    expect(find.textContaining('Di bawah ambang'), findsOneWidget);
    expect(find.textContaining('01 Kanker, puru'), findsOneWidget);
    expect(find.textContaining('IK pohon 0'), findsOneWidget);
  });

  testWidgets('basis text appears after choosing type', (t) async {
    await openTree(t);
    await t.tap(find.text('Tambah titik kerusakan'));
    await t.pumpAndSettle();
    await t.tap(find.text('Tipe kerusakan'));
    await t.pumpAndSettle();
    await t.tap(find.text('24 Daun/pucuk/tunas rusak').last);
    await t.pumpAndSettle();
    expect(find.textContaining('% dari keseluruhan daun'), findsOneWidget);
  });

  testWidgets('code 31 requires note', (t) async {
    await openTree(t, (r, m) => r.addDamagePoint(m, location: 5, typeCode: '31', severity: 20).then((_) {}));
    expect(find.textContaining('Kode 31 wajib catatan'), findsOneWidget);
  });

  testWidgets('fourth damage point button disabled', (t) async {
    await openTree(t, (r, m) async {
      for (var i = 0; i < 3; i++) {
        await r.addDamagePoint(m, location: 3, typeCode: '03', severity: 30);
      }
    });
    final b = t.widget<TextButton>(find.ancestor(of: find.text('Tambah titik kerusakan'), matching: find.byWidgetPredicate((w) => w is TextButton)));
    expect(b.onPressed, isNull);
    expect(find.textContaining('Catat 3 titik paling parah'), findsOneWidget);
  });

  testWidgets('lux under > outside shows error', (t) async {
    await openTree(t, (r, m) async {
      await r.setField('measurements', m, 'lux_outside', 50000.0);
      await r.setField('measurements', m, 'lux_under', 60000.0);
    });
    expect(find.textContaining('Kesalahan:'), findsOneWidget);
  });

  testWidgets('dieback chooser steps of 5', (t) async {
    final m = await openTree(t);
    await t.tap(find.text('Dieback (%)'));
    await t.pumpAndSettle();
    expect(find.text('5').hitTestable(), findsOneWidget);
    expect(find.text('7').hitTestable(), findsNothing);
    await t.tap(find.text('15').last);
    await t.pumpAndSettle();
    final db = repoOf(t).db;
    expect((await (db.select(db.measurements)..where((x) => x.id.equals(m))).getSingle()).dieback, 15);
  });

  testWidgets('crown result shows VCR', (t) async {
    await openTree(t, (r, m) async {
      for (final (c, v) in [
        ('height_m', 7.0), ('crown_base_m', 2.0), ('lux_outside', 50000.0), ('lux_under', 15000.0),
        ('dieback', 0.0), ('r_n', 1.2), ('r_e', 1.0), ('r_s', 1.4), ('r_w', 0.8),
      ]) {
        await r.setField('measurements', m, c, v);
      }
    });
    expect(find.textContaining('VCR 2'), findsOneWidget);
    expect(find.textContaining('3 · 3 · 3 · 3 · 1'), findsOneWidget);
  });
}
