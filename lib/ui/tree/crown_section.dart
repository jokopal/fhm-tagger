import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/repo.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../sensors/light_sensor.dart';
import '../widgets/fields.dart';
import 'damage_section.dart';
import 'identity_section.dart';

class CrownSection extends StatelessWidget {
  final TreeState st;
  const CrownSection({super.key, required this.st});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final repo = AppScope.of(context).repo;
    final m = st.m;
    final e = st.eval;
    Future<void> guard(Future<void> Function() f) async {
      try {
        await f();
      } catch (err) {
        if (context.mounted) showError(context, err);
      }
    }

    Widget lux(String col, String atCol, String label, double? initial) => Row(children: [
          Expanded(
            child: AutoField(
              table: 'measurements', rowId: m.id, column: col, label: label, initial: initial,
              onSaved: (_) => guard(() async {
                await repo.setField('measurements', m.id, atCol, DateTime.now());
                if (m.luxSource != 'manual') await repo.setField('measurements', m.id, 'lux_source', 'manual');
              }),
            ),
          ),
          IconButton(
            tooltip: l.readSensor,
            icon: const Icon(Icons.light_mode_outlined),
            onPressed: () async {
              final v = await readLightOnce();
              if (!context.mounted) return;
              if (v == null) return showError(context, StateError(l.sensorUnavailable));
              await guard(() async {
                await repo.setField('measurements', m.id, col, v);
                await repo.setField('measurements', m.id, atCol, DateTime.now());
                await repo.setField('measurements', m.id, 'lux_source', 'sensor HP');
              });
            },
          ),
        ]);

    final r = <(String, String, double?)>[('r_n', l.radiusN, m.rN), ('r_e', l.radiusE, m.rE), ('r_s', l.radiusS, m.rS), ('r_w', l.radiusW, m.rW)];
    String pct(double? v) => v == null ? '-' : '${fmtNum(v, 1)}%';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(l.secCrown),
      if (st.settings.crownMethod == 'densiometer') ...[
        AutoField(table: 'measurements', rowId: m.id, column: 'densio_spots', label: l.densioSpots, initial: m.densioSpots, integer: true),
        SwitchListTile(
          value: m.densioGrid25,
          title: Text(l.densioGrid25),
          onChanged: (v) => guard(() => repo.setField('measurements', m.id, 'densio_grid25', v)),
        ),
      ] else ...[
        lux('lux_outside', 'lux_outside_at', l.luxOutside, m.luxOutside),
        lux('lux_under', 'lux_under_at', l.luxUnder, m.luxUnder),
      ],
      DropdownButtonFormField<double>(
        initialValue: m.dieback,
        decoration: InputDecoration(labelText: l.dieback, isDense: true),
        items: [for (var v = 0; v <= 100; v += 5) DropdownMenuItem(value: v.toDouble(), child: Text('$v'))],
        onChanged: (v) => guard(() => repo.setField('measurements', m.id, 'dieback', v)),
      ),
      for (final pair in [r.sublist(0, 2), r.sublist(2)])
        Row(children: [
          for (final (i, (col, label, v)) in pair.indexed) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(child: AutoField(table: 'measurements', rowId: m.id, column: col, label: label, initial: v)),
          ],
        ]),
      for (final w in e.warnings.where((w) => !w.contains(':') || w.startsWith('error:')))
        Text(warningText(l, w), style: TextStyle(color: Theme.of(context).colorScheme.error)),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${l.lcr}: ${pct(e.lcr)} · ${l.transparency}: ${pct(e.transparency)} · ${l.density}: ${pct(e.density)}'),
            Text('${l.crownDiameter}: ${e.crownDiameter == null ? '-' : '${fmtNum(e.crownDiameter)} m'}'),
            if (e.crownClasses != null) Text('${l.crownClasses}: ${e.crownClasses!.join(' · ')}'),
            if (e.vcr != null) Text('VCR ${e.vcr}', style: Theme.of(context).textTheme.titleLarge),
          ]),
        ),
      ),
    ]);
  }
}
