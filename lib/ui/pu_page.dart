import 'package:drift/drift.dart' show OrderingTerm, TableUpdateQuery;
import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/db.dart';
import '../data/evaluate.dart';
import '../data/repo.dart';
import '../l10n/gen/app_localizations.dart';
import '../sensors/reminders.dart';
import 'tree_form_page.dart';
import 'widgets/fields.dart';
import 'widgets/gps_wait.dart';
import 'widgets/name_dialog.dart';

/// Tag berikutnya = tag angka terbesar di PU + 1.
String nextTagNo(List<Measurement> existing) {
  final nums = existing.map((m) => int.tryParse(m.tagNo)).whereType<int>();
  return '${nums.isEmpty ? 1 : nums.reduce((a, b) => a > b ? a : b) + 1}';
}

class PuPage extends StatelessWidget {
  final String puId;
  const PuPage({super.key, required this.puId});

  /// Minta cuaca bila belum dicatat / lewat batas menit. false = dibatalkan.
  static Future<bool> ensureWeather(BuildContext context, String puId) async {
    final s = AppScope.of(context);
    final last = await (s.db.select(s.db.weatherLogs)
          ..where((w) => w.puId.equals(puId))
          ..orderBy([(w) => OrderingTerm.desc(w.at)])
          ..limit(1))
        .getSingleOrNull();
    final remind = (await s.repo.settingsOf(await s.repo.projectIdOfPu(puId))).weatherRemindMin;
    if (!weatherStale(last?.at, DateTime.now(), remind)) return true;
    if (!context.mounted) return false;
    final c = await askWeather(context);
    if (c == null) return false;
    await s.repo.addWeather(puId, c);
    return true;
  }

  static Future<String?> askWeather(BuildContext context) => showDialog<String>(
        context: context,
        builder: (ctx) => SimpleDialog(
          title: Text(L.of(ctx).weatherAsk),
          children: [for (final w in weatherConditions) SimpleDialogOption(onPressed: () => Navigator.pop(ctx, w), child: Text(w))],
        ),
      );

  Future<void> _addTree(BuildContext context, List<Measurement> existing) async {
    final s = AppScope.of(context);
    if (!await ensureWeather(context, puId) || !context.mounted) return;
    final tag = await askName(context, L.of(context).tagNo, initial: nextTagNo(existing));
    if (tag == null || !context.mounted) return;
    try {
      final id = await s.repo.createMeasurement(puId, tag);
      if (context.mounted) await Navigator.push(context, MaterialPageRoute(builder: (_) => TreeFormPage(measurementId: id)));
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  Future<void> _finish(BuildContext context) async {
    final s = AppScope.of(context);
    try {
      await s.repo.finishPu(puId);
      final pu = await (s.db.select(s.db.pus)..where((p) => p.id.equals(puId))).getSingle();
      await s.repo.freezeBaselineIfFirst(pu.plotId);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  Future<void> _skip(BuildContext context, String? reason) async {
    try {
      await AppScope.of(context).repo.markSkipped(puId, reason);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  /// Titik rencana → plot milik pengamat, dengan GPS aktual.
  Future<void> _start(BuildContext context) async {
    final s = AppScope.of(context);
    final l = L.of(context);
    await withGpsDialog(context, (pos) async {
      if (pos == null) throw StateError(l.gpsUnavailable);
      await s.repo.claimPu(puId, lat: pos.lat, lon: pos.lon, accuracyM: pos.accuracyM);
    });
  }

  Future<void> _retakeGps(BuildContext context) async {
    final s = AppScope.of(context);
    final pos = await s.location.current();
    if (pos == null) {
      if (context.mounted) showError(context, StateError(L.of(context).gpsUnavailable));
      return;
    }
    try {
      await s.repo.setField('pus', puId, 'lat', pos.lat);
      await s.repo.setField('pus', puId, 'lon', pos.lon);
      await s.repo.setField('pus', puId, 'accuracy_m', pos.accuracyM);
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = L.of(context);
    return StreamBuilder<Pu>(
      stream: (s.db.select(s.db.pus)..where((p) => p.id.equals(puId))).watchSingle(),
      builder: (c, snap) {
        final pu = snap.data;
        if (pu == null) return const Scaffold(body: SizedBox.shrink());
        return Scaffold(
          appBar: AppBar(title: Text('${l.pu} ${pu.code}'), actions: [
            if (!pu.finished) TextButton(onPressed: () => _finish(c), child: Text(l.finishPu)) else Center(child: Text(l.finished)),
          ]),
          floatingActionButton: _TreesStream(
            puId: puId,
            builder: (c, rows) => FloatingActionButton(
                tooltip: l.add, onPressed: () => _addTree(c, rows.map((e) => e.$1).toList()), child: const Icon(Icons.add)),
          ),
          body: ListView(children: [
            if (pu.skipReason != null)
              MaterialBanner(
                content: Text(l.skippedAs(pu.skipReason!)),
                actions: [TextButton(onPressed: () => _skip(c, null), child: Text(l.unskip))],
              )
            else if (pu.planned)
              MaterialBanner(
                content: Text(l.plannedPoint),
                actions: [
                  TextButton(
                    onPressed: () async {
                      final reason = await askName(c, l.skipReason);
                      if (reason != null && c.mounted) await _skip(c, reason);
                    },
                    child: Text(l.markSkipped),
                  ),
                  FilledButton(onPressed: () => _start(c), child: Text(l.startHere)),
                ],
              ),
            if (pu.lat == null)
              MaterialBanner(
                content: Text(l.gpsUnavailable),
                actions: [TextButton(onPressed: () => _retakeGps(c), child: Text(l.gpsRetake))],
              )
            else
              ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text('${pu.lat!.toStringAsFixed(6)}, ${pu.lon!.toStringAsFixed(6)}'),
                subtitle: Text('${l.accuracy} ± ${fmtNum(pu.accuracyM, 1)} m'),
                trailing: IconButton(tooltip: l.gpsRetake, onPressed: () => _retakeGps(c), icon: const Icon(Icons.my_location)),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                Expanded(child: AutoField(table: 'pus', rowId: puId, column: 'slope_deg', label: l.slopeDeg, initial: pu.slopeDeg)),
                const SizedBox(width: 12),
                _WeatherChip(puId: puId),
              ]),
            ),
            const Divider(),
            _TreesStream(
              puId: puId,
              builder: (c, rows) => Column(children: [
                for (final (m, e) in rows)
                  ListTile(
                    leading: Icon(e.blocking ? Icons.error_outline : Icons.check, color: e.blocking ? Colors.orange : Colors.green),
                    title: Text('${l.tag} ${m.tagNo}'),
                    subtitle: Text(e.blocking ? l.incomplete : l.complete),
                    onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => TreeFormPage(measurementId: m.id))),
                  ),
              ]),
            ),
          ]),
        );
      },
    );
  }
}

/// Pohon PU + evaluasi, diperbarui saat pohon/batang/titik berubah.
class _TreesStream extends StatelessWidget {
  final String puId;
  final Widget Function(BuildContext, List<(Measurement, TreeEval)>) builder;
  const _TreesStream({required this.puId, required this.builder});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final trigger = s.db
        .tableUpdates(TableUpdateQuery.onAllTables([s.db.measurements, s.db.stems, s.db.damagePoints]))
        .map((_) => 0);
    return StreamBuilder<int>(
      stream: trigger,
      builder: (c, _) => FutureBuilder<List<(Measurement, TreeEval)>>(
        future: s.repo.evaluatePu(puId),
        builder: (c, snap) => builder(c, snap.data ?? const []),
      ),
    );
  }
}

class _WeatherChip extends StatelessWidget {
  final String puId;
  const _WeatherChip({required this.puId});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return StreamBuilder<WeatherLog?>(
      stream: (s.db.select(s.db.weatherLogs)
            ..where((w) => w.puId.equals(puId))
            ..orderBy([(w) => OrderingTerm.desc(w.at)])
            ..limit(1))
          .watchSingleOrNull(),
      builder: (c, snap) => ActionChip(
        avatar: const Icon(Icons.wb_sunny_outlined, size: 18),
        label: Text(snap.data?.condition ?? L.of(c).weather),
        onPressed: () async {
          final w = await PuPage.askWeather(c);
          if (w != null) await s.repo.addWeather(puId, w);
        },
      ),
    );
  }
}
