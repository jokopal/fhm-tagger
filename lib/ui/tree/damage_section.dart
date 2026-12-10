import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/repo.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../sensors/light_sensor.dart';
import '../widgets/damage_type_picker.dart';
import '../widgets/fields.dart';
import 'identity_section.dart';

String warningText(L l, String w) {
  final key = w.split(':').first;
  return switch (key) {
    'belowThreshold' => l.wBelowThreshold,
    'oddPair' => l.wOddPair,
    'noteRequired' => l.wNoteRequired,
    'photoNeeded' => l.wPhotoNeeded,
    'luxGap' => l.wLuxGap,
    'note999' => l.wNote999,
    'belowMinDiameter' => l.wBelowMinDiameter,
    'error' => l.errorPrefix(w.substring(6)),
    _ => w,
  };
}

class DamageSection extends StatelessWidget {
  final TreeState st;
  const DamageSection({super.key, required this.st});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final repo = AppScope.of(context).repo;
    final e = st.eval;
    Future<void> guard(Future<void> Function() f) async {
      try {
        await f();
      } catch (err) {
        if (context.mounted) showError(context, err);
      }
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(l.secDamage),
      Text(l.top3Reminder, style: Theme.of(context).textTheme.bodySmall),
      Wrap(spacing: 8, children: [
        OutlinedButton(
          onPressed: st.points.isEmpty ? null : () => guard(() async {
                for (final p in st.points) {
                  await repo.deleteRow('damage_points', p.id);
                }
              }),
          child: Text(l.noDamage),
        ),
        TextButton.icon(
          icon: const Icon(Icons.add),
          label: Text(l.addDamage),
          onPressed: st.points.length >= 3
              ? null
              : () async {
                  final r = await askDamagePoint(context, st.types);
                  if (r != null) await guard(() => repo.addDamagePoint(st.m.id, location: r.$1, typeCode: r.$2, severity: r.$3).then((_) {}));
                },
        ),
      ]),
      for (final (i, p) in st.points.indexed)
        Card(
          key: ValueKey(p.id),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(
                  child: Text('${l.location} ${p.location} · ${p.typeCode} ${st.types[p.typeCode]?.name ?? '?'}',
                      style: Theme.of(context).textTheme.titleSmall),
                ),
                IconButton(tooltip: l.delete, icon: const Icon(Icons.delete_outline), onPressed: () => guard(() => repo.deleteRow('damage_points', p.id))),
              ]),
              if (st.types[p.typeCode] != null) Text(typeInfo(l, st.types[p.typeCode]!), style: Theme.of(context).textTheme.bodySmall),
              Row(children: [
                Expanded(child: AutoField(table: 'damage_points', rowId: p.id, column: 'severity', label: l.severity, initial: p.severity, required: true)),
                IconButton(
                  tooltip: l.photo,
                  icon: Icon(p.photoPath == null ? Icons.add_a_photo_outlined : Icons.photo),
                  onPressed: () async {
                    final path = await takePhoto();
                    if (path != null) await guard(() => repo.setField('damage_points', p.id, 'photo_path', path));
                  },
                ),
              ]),
              AutoField(table: 'damage_points', rowId: p.id, column: 'note', label: l.note, initial: p.note, numeric: false),
              if (i < e.points.length && e.points[i] != null) Text(l.ikPoint(fmtNum(e.points[i]!.ik))),
              for (final w in e.warnings.where((w) => w.endsWith(':${p.idx}')))
                Text(warningText(l, w), style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ]),
          ),
        ),
      if (e.ik != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(l.ikTree(fmtNum(e.ik)), style: Theme.of(context).textTheme.titleSmall)),
      SwitchListTile(
        value: st.m.doubtful,
        title: Text(l.doubtful),
        onChanged: (v) => guard(() => repo.setField('measurements', st.m.id, 'doubtful', v)),
        secondary: IconButton(
          tooltip: l.photo,
          icon: Icon(st.m.photoPath == null ? Icons.add_a_photo_outlined : Icons.photo),
          onPressed: () async {
            final path = await takePhoto();
            if (path != null) await guard(() => repo.setField('measurements', st.m.id, 'photo_path', path));
          },
        ),
      ),
    ]);
  }
}
