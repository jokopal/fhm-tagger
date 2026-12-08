import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/db.dart';
import '../l10n/gen/app_localizations.dart';
import '../package/fhmt.dart';
import 'widgets/fields.dart';

String _time(DateTime t) => t.toLocal().toIso8601String().substring(0, 16).replaceFirst('T', ' ');

/// Pilih berkas .fhmt → gabung → selesaikan bentrok satu per satu.
Future<void> importFlow(BuildContext context) async {
  final s = AppScope.of(context);
  final l = L.of(context);
  final bytes = await s.io.pickFile();
  if (bytes == null || !context.mounted) return;
  // Dialog tunggu modal: paket besar butuh waktu, dan mencegah impor ganda.
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(content: Row(children: [const CircularProgressIndicator(), const SizedBox(width: 16), Text(l.importing)])),
    ),
  );
  ImportResult? r;
  String? error;
  try {
    r = await importPackage(s.db, bytes, photoDir: await s.io.photoDir());
  } on FormatException catch (e) {
    error = e.message;
  } catch (e) {
    error = '$e';
  }
  if (!context.mounted) return;
  Navigator.pop(context);
  if (r == null) {
    showError(context, StateError(l.importFailed(error ?? l.notPackage)));
    return;
  }
  for (final c in r.conflicts) {
    if (!context.mounted) return;
    final pu = await (s.db.select(s.db.pus)..where((p) => p.id.equals(c.puId))).getSingle();
    final plot = await (s.db.select(s.db.plots)..where((p) => p.id.equals(pu.plotId))).getSingle();
    final local = await (s.db.select(s.db.measurements)..where((m) => m.id.equals(c.localId))).getSingle();
    final inc = Measurement.fromJson(c.incoming);
    if (!context.mounted) return;
    final keep = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (d) => AlertDialog(
        title: Text(l.conflictTitle(c.tagNo)),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.conflictWhere(plot.code, pu.code), style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(l.conflictBody),
          const SizedBox(height: 8),
          Text(l.conflictVersion(l.versionLocal, local.observer, _time(local.updatedAt))),
          Text(l.conflictVersion(l.versionIncoming, inc.observer, _time(inc.updatedAt))),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l.keepLocal)),
          FilledButton(onPressed: () => Navigator.pop(d, true), child: Text(l.keepIncoming)),
        ],
      ),
    );
    await resolveConflict(s.db, c, keepIncoming: keep ?? false);
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.importDone(r.added, r.updated, r.skipped))));
  }
}
