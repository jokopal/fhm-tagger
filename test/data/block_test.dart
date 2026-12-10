import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:flutter_test/flutter_test.dart';

import 'plot_service_test.dart' show fullTree;

void main() {
  late AppDb db;
  late String who;
  late Repo repo;
  late String block;
  setUp(() async {
    db = AppDb(NativeDatabase.memory());
    who = 'A';
    repo = Repo(db, observer: () => who);
    block = await repo.createPlot(await repo.createPeriod(await repo.createProject(name: 'Uji'), 'S1'), 'B1');
    await repo.setBoundary(block, [(-3.5, 122.1), (-3.5, 122.101), (-3.499, 122.101), (-3.499, 122.1)]);
  });
  tearDown(() => db.close());

  test('planned plots, claim by another observer, non-plot does not block final', () async {
    await repo.createPlannedUnits(block, [(-3.4995, 122.1005), (-3.4993, 122.1005)], a: 32, b: 32, azimuthDeg: 90);
    var pus = await db.select(db.pus).get();
    expect(pus.map((p) => (p.code, p.planned)), [('1', true), ('2', true)]);

    who = 'B';
    await repo.claimPu(pus[0].id, lat: -3.49951, lon: 122.10051, accuracyM: 4);
    await fullTree(repo, pus[0].id, '1', 5);
    await repo.finishPu(pus[0].id);
    expect(await repo.isPlotFinal(block), isFalse);

    await repo.markSkipped(pus[1].id, 'jalan tambang');
    expect(await repo.isPlotFinal(block), isTrue);
    final s = await repo.scorePlotOf(block);
    expect(s.units, 1);
    expect(s.pus.keys, ['1']);
    final (n, area, intensity) = await repo.blockSampling(block);
    expect(n, 1);
    expect(intensity, closeTo(168.334 / area * 100, 1e-6));
    pus = await db.select(db.pus).get();
    expect(pus[0].observer, 'B');
    expect(pus[0].planned, isFalse);
  });

  test('regenerating keeps measured plots; plot with trees cannot be skipped', () async {
    await repo.createPlannedUnits(block, [(-3.4995, 122.1005), (-3.4993, 122.1005)], a: 32, b: 32, azimuthDeg: 90);
    final first = (await db.select(db.pus).get()).first.id;
    await repo.createMeasurement(first, '1');
    await expectLater(repo.markSkipped(first, 'kolam'), throwsStateError);
    await repo.createPlannedUnits(block, [(-3.4991, 122.1005)], a: 40, b: 40, azimuthDeg: 0);
    expect((await db.select(db.pus).get()).map((p) => p.code), ['1', '2']);
    expect((await db.select(db.plots).get()).single.gridA, 40);
  });
}
