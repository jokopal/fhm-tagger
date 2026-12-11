import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';
import 'package:fhm_tagger/data/settings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('old settings json without method means reklamasi', () {
    final s = ProjectSettings.fromJson('{"maxStems":10}');
    expect(s.method, 'reklamasi');
    expect(s.radiusM, 7.32);
    expect(s.minDiameterCm, 0);
    expect(s.unitAreaM2, closeTo(168.334, 1e-3));
  });

  test('fhm defaults and locked radius', () {
    const f = ProjectSettings.fhm();
    expect(f.minDiameterCm, 12.7);
    expect(f.radiusM, 7.32);
    expect(ProjectSettings.fromJson('{"method":"fhm","radiusM":17.8,"minDiameterCm":20}').radiusM, 7.32);
    expect(ProjectSettings.fromJson('{"method":"fhm","minDiameterCm":20}').minDiameterCm, 20);
    final r = ProjectSettings.fromJson(const ProjectSettings(radiusM: 17.8).toJson());
    expect(r.radiusM, 17.8);
  });

  test('createProject stores method', () async {
    final db = AppDb(NativeDatabase.memory());
    final repo = Repo(db, observer: () => 'A');
    final p = await repo.createProject(name: 'Uji', method: 'fhm');
    expect((await repo.settingsOf(p)).method, 'fhm');
    expect((await repo.settingsOf(p)).minDiameterCm, 12.7);
    await db.close();
  });
}
