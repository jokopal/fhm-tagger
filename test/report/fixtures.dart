import 'package:drift/native.dart';
import 'package:fhm_tagger/data/db.dart';
import 'package:fhm_tagger/data/repo.dart';

/// Pohon hidup lengkap (tinggi 1 m → DRC), tanpa kerusakan kecuali [damage].
Future<String> fullTree(Repo r, String pu, String tag, double drcCm, {double height = 1.0, (int, String, double)? damage}) async {
  final m = await r.createMeasurement(pu, tag);
  for (final (c, v) in [
    ('height_m', height), ('crown_base_m', 0.2), ('lux_outside', 50000.0), ('lux_under', 15000.0),
    ('dieback', 0.0), ('r_n', 1.0), ('r_e', 1.0), ('r_s', 1.0), ('r_w', 1.0),
  ]) {
    await r.setField('measurements', m, c, v);
  }
  await r.setField('measurements', m, 'lux_outside_at', DateTime(2026, 12, 8, 9));
  await r.setField('measurements', m, 'lux_under_at', DateTime(2026, 12, 8, 9));
  await r.addStem(m, drcCm);
  if (damage != null) await r.addDamagePoint(m, location: damage.$1, typeCode: damage.$2, severity: damage.$3);
  return m;
}

class Fx {
  final AppDb db;
  final Repo repo;
  late String project;
  Fx._(this.db, this.repo);
  static Future<Fx> create() async {
    final db = AppDb(NativeDatabase.memory());
    final fx = Fx._(db, Repo(db, observer: () => 'A'));
    fx.project = await fx.repo.createProject(name: 'Uji', preset: 'reklamasi_nikel');
    return fx;
  }

  /// Periode berisi plot 'Mawar' dengan PU '1'..'n' (DRC sesuai [drc]); PU 1 punya GPS.
  Future<String> period(String name, List<double> drc, {bool finish = true, bool deadInPu1 = false}) async {
    final pe = await repo.createPeriod(project, name);
    final pl = await repo.createPlot(pe, 'Mawar');
    for (var i = 0; i < drc.length; i++) {
      final pu = await repo.createPu(pl, '${i + 1}', lat: i == 0 ? -3.5 : null, lon: i == 0 ? 122.1 : null, accuracyM: i == 0 ? 4 : null);
      await fullTree(repo, pu, '1', drc[i], damage: i == 0 ? (3, '03', 35) : null);
      if (i == 0 && deadInPu1) {
        final d = await repo.createMeasurement(pu, '2');
        await repo.setField('measurements', d, 'status', 'dead');
        await repo.setField('measurements', d, 'death_cause', '600');
      }
      if (finish) await repo.finishPu(pu);
    }
    if (finish) await repo.freezeBaselineIfFirst(pl);
    return pe;
  }
}
