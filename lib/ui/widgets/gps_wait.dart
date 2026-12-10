import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../l10n/gen/app_localizations.dart';
import 'fields.dart';

typedef Fix = ({double lat, double lon, double accuracyM});

/// Ambil GPS (≤ 20 dtk) di balik dialog modal lalu jalankan [then]; null bila gagal (galat ditampilkan).
Future<T?> withGpsDialog<T>(BuildContext context, Future<T> Function(Fix? pos) then) async {
  final s = AppScope.of(context);
  final l = L.of(context);
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(content: Row(children: [const CircularProgressIndicator(), const SizedBox(width: 16), Text(l.waitingGps)])),
    ),
  );
  try {
    final r = await then(await s.location.current());
    if (context.mounted) Navigator.pop(context);
    return r;
  } catch (e) {
    if (context.mounted) {
      Navigator.pop(context);
      showError(context, e);
    }
    return null;
  }
}
