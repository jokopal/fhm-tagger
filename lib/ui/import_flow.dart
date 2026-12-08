import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../l10n/gen/app_localizations.dart';
import '../package/fhmt.dart';
import 'widgets/fields.dart';

/// Pilih berkas .fhmt → gabung → selesaikan bentrok satu per satu.
Future<void> importFlow(BuildContext context) async {
  final s = AppScope.of(context);
  final l = L.of(context);
  final bytes = await s.io.pickFile();
  if (bytes == null || !context.mounted) return;
  final ImportResult r;
  try {
    r = await importPackage(s.db, bytes, photoDir: await s.io.photoDir());
  } on FormatException {
    if (context.mounted) showError(context, StateError(l.notPackage));
    return;
  }
  for (final c in r.conflicts) {
    if (!context.mounted) return;
    final keep = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (d) => AlertDialog(
        title: Text(l.conflictTitle(c.tagNo)),
        content: Text(l.conflictBody),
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
