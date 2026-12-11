import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:flutter_test/flutter_test.dart';

import 'plot_service_test.dart' show fullTree;

/// Pohon FHM lengkap (DBH): tinggi 7 m.
Future<String> dbhTree(Repo r, String pu, String tag, double cm) async {
  final m = await fullTree(r, pu, tag, cm);
  await r.setField('measurements', m, 'height_m', 7.0);
  await r.setField('measurements', m, 'crown_base_m', 2.0);
  return m;
}

void main() {
  late AppDb db;
  late Repo repo;
  late String period;
  setUp(() async {
    db = AppDb(NativeDatabase.memory());
    repo = Repo(db, observer: () => 'A');
    period = await repo.createPeriod(await repo.createProject(name: 'Uji', method: 'fhm'), 'S1');
  });
  tearDown(() => db.close());

  Future<(String, List<String>)> cluster(String code, double cm, {int subplots = 4, bool finish = true}) async {
    final pl = await repo.createPlot(period, code);
    final pus = <String>[];
    for (var i = 1; i <= subplots; i++) {
      final pu = await repo.createPu(pl, '$i');
      await dbhTree(repo, pu, '1', cm);
      if (finish) await repo.finishPu(pu);
      pus.add(pu);
    }
    return (pl, pus);
  }

  test('fhm scores clusters against each other', () async {
    final (a, _) = await cluster('A', 20);
    final (b, _) = await cluster('B', 15);
    final sa = await repo.scorePlotOf(a), sb = await repo.scorePlotOf(b);
    expect(sa.units, 2);
    expect(sa.plotProd, 10);
    expect(sb.plotProd, 1);
    expect(sa.pus.keys, containsAll(['1', '2', '3', '4']));
    expect(sa.tables.dbh!.max, closeTo(4 * 0.0314159 / 0.0673336, 1e-3));
    expect(await repo.isPlotFinal(a), isTrue);
  });

  test('single cluster scores 10 and reports one unit', () async {
    final (a, _) = await cluster('A', 20);
    final s = await repo.scorePlotOf(a);
    expect(s.units, 1);
    expect(s.plotTotal, 30);
  });

  test('cluster with three subplots is not final and uses their area', () async {
    final (a, _) = await cluster('A', 20, subplots: 3);
    expect(await repo.isPlotFinal(a), isFalse);
    expect((await repo.scorePlotOf(a)).tables.dbh!.max, closeTo(3 * 0.0314159 / 0.0505002, 1e-3));
  });

  test('tree below minimum diameter is excluded and does not block', () async {
    final pl = await repo.createPlot(period, 'A');
    final pu = await repo.createPu(pl, '1');
    await dbhTree(repo, pu, '1', 10);
    final e = (await repo.evaluatePu(pu)).single.$2;
    expect(e.excluded, isTrue);
    expect(e.warnings, contains('belowMinDiameter'));
    expect(e.result, isNull);
    expect(e.blocking, isFalse);
  });

  test('cluster cannot have a fifth subplot', () async {
    final pl = await repo.createCluster(period, 'A');
    await expectLater(repo.createPu(pl, '5'), throwsStateError);
  });
}
