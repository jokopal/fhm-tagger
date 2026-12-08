import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/package/fhmt.dart';
import 'package:fhm_tagger/ui/report_page.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('report page shares xlsx', (t) async {
    await pumpApp(t);
    final pe = await seed(t, (r) async {
      final p = await r.createProject(name: 'Uji');
      final pe = await r.createPeriod(p, 'S1');
      await r.createPu(await r.createPlot(pe, 'Mawar'), '1');
      return pe;
    });
    await openPage(t, ReportPage(periodId: pe));
    await t.tap(find.text('Excel (XLSX)'));
    await t.pumpAndSettle();
    expect(shared.length, 1);
    expect(shared.single, endsWith('.xlsx'));
  });

  testWidgets('import dialog shows conflict choice', (t) async {
    final db = await pumpApp(t);
    final other = AppDb(NativeDatabase.memory());
    final ro = Repo(other, observer: () => 'A');
    final p = await ro.createProject(name: 'Uji');
    final pu = await ro.createPu(await ro.createPlot(await ro.createPeriod(p, 'S1'), 'Mawar'), '1');
    await importPackage(db, await exportPackage(other, p), photoDir: '.');
    final mine = await repoOf(t).createMeasurement(pu, '1');
    final theirs = await ro.createMeasurement(pu, '1');
    pickedBytes = await exportPackage(other, p);
    await t.tap(find.byTooltip('Impor paket'));
    await t.pumpAndSettle();
    expect(find.textContaining('Bentrok'), findsOneWidget);
    expect(find.textContaining('Plot Mawar · PU 1'), findsOneWidget);
    await t.tap(find.text('Pakai versi paket'));
    await t.pumpAndSettle();
    final ms = await db.select(db.measurements).get();
    expect(ms.single.id, theirs);
    expect(ms.single.id, isNot(mine));
    await other.close();
  });

  testWidgets('import shows reason for broken package', (t) async {
    await pumpApp(t);
    final out = Archive();
    final js = utf8.encode(jsonEncode({'format': 'fhmt'}));
    out.addFile(ArchiveFile('data.json', js.length, js));
    pickedBytes = ZipEncoder().encode(out);
    await t.tap(find.byTooltip('Impor paket'));
    await t.pumpAndSettle();
    expect(find.textContaining('Paket rusak'), findsOneWidget);
  });
}
