import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('first launch asks observer name', (t) async {
    await pumpApp(t, observer: null);
    expect(find.text('Nama pengamat'), findsOneWidget);
    await t.enterText(find.byType(EditableText), 'Grace');
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    expect(find.text('Proyek'), findsOneWidget);
  });

  testWidgets('create project with preset then period then plot', (t) async {
    final db = await pumpApp(t);
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText).first, 'Reklamasi 2026');
    await t.tap(find.text('Preset jenis reklamasi nikel'));
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    expect(find.text('Reklamasi 2026'), findsOneWidget);
    expect((await db.select(db.species).get()).length, 8);

    await t.tap(find.text('Reklamasi 2026'));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), '2026-S2');
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    await t.tap(find.text('2026-S2'));
    await t.pumpAndSettle();
    await t.tap(find.byTooltip('Tambah'));
    await t.pumpAndSettle();
    await t.enterText(find.byType(EditableText), 'Mawar');
    await t.tap(find.text('Simpan').last);
    await t.pumpAndSettle();
    expect(find.text('Mawar'), findsOneWidget);
    expect(find.text('SEMENTARA'), findsOneWidget);
  });
}
