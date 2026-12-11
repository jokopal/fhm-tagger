import 'package:drift/native.dart';
import 'package:fhm_tagger/core/plot_scoring.dart';
import 'package:fhm_tagger/core/scoring.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pohon hidup lengkap: tinggi 1 m (DRC), tanpa kerusakan, tajuk seragam.
Future<String> fullTree(Repo r, String pu, String tag, double drcCm) async {
  final m = await r.createMeasurement(pu, tag);
  for (final (c, v) in [
    ('height_m', 1.0), ('crown_base_m', 0.2), ('lux_outside', 50000.0), ('lux_under', 15000.0),
    ('dieback', 0.0), ('r_n', 1.0), ('r_e', 1.0), ('r_s', 1.0), ('r_w', 1.0),
  ]) {
    await r.setField('measurements', m, c, v);
  }
  await r.setField('measurements', m, 'lux_outside_at', DateTime(2026, 12, 8, 9));
  await r.setField('measurements', m, 'lux_under_at', DateTime(2026, 12, 8, 9));
  await r.addStem(m, drcCm);
  return m;
}

void main() {
  late AppDb db;
  late Repo repo;
  late String project;
  setUp(() async {
    db = AppDb(NativeDatabase.memory());
    repo = Repo(db, observer: () => 'A');
    project = await repo.createProject(name: 'Uji');
  });
  tearDown(() => db.close());

  Future<String> plotWith(String period, List<double> drc) async {
    final pl = await repo.createPlot(period, 'Mawar');
    for (var i = 0; i < drc.length; i++) {
      final pu = await repo.createPu(pl, '${i + 1}');
      await fullTree(repo, pu, '1', drc[i]);
      await repo.finishPu(pu);
    }
    return pl;
  }

  test('scorePlotOf matches core', () async {
    final pl = await plotWith(await repo.createPeriod(project, 'S1'), [3, 4, 5]);
    final s = await repo.scorePlotOf(pl);
    expect(s.pus['1']!.sDrc, 1);
    expect(s.pus['3']!.sDrc, 10);
    expect(s.pus['3']!.total, 30);
    expect(s.pus['1']!.total, 21);
    expect(s.plotTotal, isNotNull);
  });

  test('finishPu rejects incomplete tree', () async {
    final pl = await repo.createPlot(await repo.createPeriod(project, 'S1'), 'Mawar');
    final pu = await repo.createPu(pl, '1');
    await repo.createMeasurement(pu, '7');
    await expectLater(repo.finishPu(pu), throwsA(isA<StateError>().having((e) => e.message, 'msg', contains('7'))));
    expect(await repo.isPlotFinal(pl), isFalse);
  });

  test('baseline frozen once', () async {
    final p1 = await plotWith(await repo.createPeriod(project, 'S1'), [3, 4, 5]);
    expect(await repo.isPlotFinal(p1), isTrue);
    await repo.freezeBaselineIfFirst(p1);
    final p2 = await plotWith(await repo.createPeriod(project, 'S2'), [6, 7, 8]);
    await repo.freezeBaselineIfFirst(p2);
    expect((await db.select(db.baselines).get()).length, 1);
    final abs = await repo.scorePlotOf(p2, absolute: true);
    expect(abs.tables.drc!.max, closeTo(0.11664, 1e-4)); // LBDS DRC 5 cm (m²/ha) dari periode 1
    expect(abs.pus['1']!.sDrc, 10);
    final rel = await repo.scorePlotOf(p2);
    expect(rel.pus['1']!.sDrc, 1);
  });

  test('baseline json roundtrip', () {
    const b = PlotBaseline(drc: ClassTable(0.001, 0.003, ascending: true), ik: ClassTable(0, 2, ascending: false));
    final r = baselineFromJson(baselineToJson(b));
    expect(r.dbh, isNull);
    expect(r.drc!.max, 0.003);
    expect(r.ik!.ascending, isFalse);
  });
}
