import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDb db;
  late Repo a, b;
  late String plot, pu;
  setUp(() async {
    db = AppDb(NativeDatabase.memory());
    a = Repo(db, observer: () => 'A');
    b = Repo(db, observer: () => 'B');
    final p = await a.createProject(name: 'Uji');
    plot = await a.createPlot(await a.createPeriod(p, 'S1'), 'Mawar');
    pu = await a.createPu(plot, '1');
  });
  tearDown(() => db.close());

  test('other observer cannot add tree or weather to PU', () async {
    await expectLater(b.createMeasurement(pu, '1'), throwsStateError);
    await expectLater(b.addWeather(pu, 'cerah'), throwsStateError);
    final m = await a.createMeasurement(pu, '1');
    await expectLater(b.addStem(m, 10), throwsStateError);
    await expectLater(b.addDamagePoint(m, location: 3, typeCode: '03', severity: 30), throwsStateError);
    await expectLater(b.deleteTree(m), throwsStateError);
    await expectLater(b.finishPu(pu), throwsStateError);
    expect((await db.select(db.measurements).get()).length, 1);
    expect(await db.select(db.weatherLogs).get(), isEmpty);
  });

  test('editing a finished PU reopens it', () async {
    final m = await a.createMeasurement(pu, '1');
    await a.setField('measurements', m, 'status', 'dead');
    await a.setField('measurements', m, 'death_cause', '600');
    await a.finishPu(pu);
    expect(await a.isPlotFinal(plot), isTrue);
    await a.setField('measurements', m, 'status', 'alive');
    expect(await a.isPlotFinal(plot), isFalse);
    await a.setField('measurements', m, 'status', 'dead');
    await a.finishPu(pu);
    await a.createMeasurement(pu, '2');
    expect(await a.isPlotFinal(plot), isFalse);
  });

  test('duplicate PU and plot codes rejected', () async {
    await expectLater(a.createPu(plot, '1'), throwsStateError);
    final period = (await db.select(db.plots).getSingle()).periodId;
    await expectLater(a.createPlot(period, 'Mawar'), throwsStateError);
  });

  test('deleteTree removes stems and damage points', () async {
    final m = await a.createMeasurement(pu, '1');
    await a.addStem(m, 10);
    await a.addDamagePoint(m, location: 3, typeCode: '03', severity: 30);
    await a.deleteTree(m);
    expect(await db.select(db.measurements).get(), isEmpty);
    expect(await db.select(db.stems).get(), isEmpty);
    expect(await db.select(db.damagePoints).get(), isEmpty);
  });
}
