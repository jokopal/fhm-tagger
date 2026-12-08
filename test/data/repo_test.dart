import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/data/settings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDb db;
  late Repo repo;
  setUp(() {
    db = AppDb(NativeDatabase.memory());
    repo = Repo(db, observer: () => 'A');
  });
  tearDown(() => db.close());

  test('createProject seeds 17 damage types and preset species', () async {
    final p = await repo.createProject(name: 'Uji', preset: 'reklamasi_nikel');
    final types = await repo.damageTypesOf(p);
    expect(types.length, 17);
    expect(types['07']!.weight, 1.0);
    final sp = await (db.select(db.species)).get();
    expect(sp.map((s) => s.name), containsAll(['sengon laut', 'sengon buto', 'johar', 'bitti', 'mahoni', 'jambu mete', 'kayu putih', 'salam']));
    expect(sp.length, 8);
  });

  test('settings json roundtrip', () {
    const s = ProjectSettings(maxStems: 8, crownMethod: 'densiometer');
    final r = ProjectSettings.fromJson(s.toJson());
    expect(r.maxStems, 8);
    expect(r.crownMethod, 'densiometer');
    expect(r.luxGapSec, 60);
  });

  test('settings locked after first tree', () async {
    final p = await repo.createProject(name: 'Uji');
    await repo.updateSettings(p, const ProjectSettings(maxStems: 5));
    final pe = await repo.createPeriod(p, '2026-S2');
    final pl = await repo.createPlot(pe, 'Mawar');
    final pu = await repo.createPu(pl, '1');
    await repo.createMeasurement(pu, '1');
    expect(() => repo.updateSettings(p, const ProjectSettings()), throwsStateError);
  });

  test('duplicate tag in same PU rejected', () async {
    final p = await repo.createProject(name: 'Uji');
    final pu = await repo.createPu(await repo.createPlot(await repo.createPeriod(p, 'S1'), 'A'), '1');
    await repo.createMeasurement(pu, '7');
    expect(() => repo.createMeasurement(pu, '7'), throwsStateError);
  });

  test('pu observer from profile and weather log', () async {
    final p = await repo.createProject(name: 'Uji');
    final pu = await repo.createPu(await repo.createPlot(await repo.createPeriod(p, 'S1'), 'A'), '1', lat: -3.1, lon: 122.4, accuracyM: 5);
    await repo.addWeather(pu, 'cerah');
    final row = await (db.select(db.pus)).getSingle();
    expect(row.observer, 'A');
    expect(row.lat, -3.1);
    expect((await db.select(db.weatherLogs).get()).single.condition, 'cerah');
    expect(() => repo.addWeather(pu, 'hujan'), throwsArgumentError);
  });
}
