import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/app_localizations.dart';

/// Dialog satu isian teks; null bila dibatalkan / kosong.
Future<String?> askName(BuildContext context, String label, {String initial = ''}) {
  final c = TextEditingController(text: initial);
  final l = L.of(context);
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(label),
      content: TextField(controller: c, autofocus: true),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim().isEmpty ? null : c.text.trim()), child: Text(l.save)),
      ],
    ),
  );
}

/// Daftar standar: stream baris + ketuk + FAB tambah.
class RowList<T> extends StatelessWidget {
  final Stream<List<T>> stream;
  final Widget Function(BuildContext, T) item;
  const RowList({super.key, required this.stream, required this.item});

  @override
  Widget build(BuildContext context) => StreamBuilder<List<T>>(
        stream: stream,
        builder: (c, s) {
          final rows = s.data ?? const [];
          if (rows.isEmpty) return Center(child: Text(L.of(c).emptyList));
          return ListView(children: [for (final r in rows) item(c, r)]);
        },
      );
}
