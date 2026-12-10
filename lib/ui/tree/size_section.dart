import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../core/diameter.dart';
import '../../data/repo.dart';
import '../../l10n/gen/app_localizations.dart';
import '../widgets/fields.dart';
import 'height_calc_dialog.dart';
import 'identity_section.dart';

class SizeSection extends StatelessWidget {
  final TreeState st;
  const SizeSection({super.key, required this.st});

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

    Future<void> calc(String col, {required bool total}) async {
      final r = await showHeightCalc(context);
      if (r == null) return;
      await guard(() async {
        await repo.setField('measurements', m.id, col, double.parse(r.$1.toStringAsFixed(2)));
        if (total) await repo.setField('measurements', m.id, 'height_method', r.$2);
      });
    }

    final point = e.point == null ? '' : (e.point == MeasurePoint.dbh ? 'DBH' : 'DRC');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(l.secSize),
      Row(children: [
        Expanded(
          child: AutoField(
            key: const ValueKey('height_m'),
            table: 'measurements', rowId: m.id, column: 'height_m', label: l.heightTotal, initial: m.heightM,
            onSaved: (_) {
              if (m.heightMethod != 'ketik langsung') repo.setField('measurements', m.id, 'height_method', 'ketik langsung');
            },
          ),
        ),
        IconButton(tooltip: l.calcHeight, icon: const Icon(Icons.straighten), onPressed: () => calc('height_m', total: true)),
      ]),
      Row(children: [
        Expanded(child: AutoField(key: const ValueKey('crown_base_m'), table: 'measurements', rowId: m.id, column: 'crown_base_m', label: l.crownBase, initial: m.crownBaseM)),
        IconButton(tooltip: l.calcCrownBase, icon: const Icon(Icons.straighten), onPressed: () => calc('crown_base_m', total: false)),
      ]),
      if (!st.settings.isFhm) ...[
        const SizedBox(height: 12),
        Text(l.measurePoint),
        SegmentedButton<String>(
          segments: [
            ButtonSegment(value: '', label: Text(l.pointAuto)),
            ButtonSegment(value: 'dbh', label: Text(l.pointDbh)),
            ButtonSegment(value: 'drc', label: Text(l.pointDrc)),
          ],
          selected: {m.measurePoint ?? ''},
          onSelectionChanged: (v) => guard(() => repo.setField('measurements', m.id, 'measure_point', v.first.isEmpty ? null : v.first)),
        ),
        AutoField(table: 'measurements', rowId: m.id, column: 'measure_height_m', label: l.measureHeight, initial: m.measureHeightM),
      ],
      const SizedBox(height: 12),
      Row(children: [
        Expanded(
          child: SegmentedButton<String>(
            segments: [
              ButtonSegment(value: 'diameter', label: Text(l.modeDiameter)),
              ButtonSegment(value: 'circumference', label: Text(l.modeCircumference)),
            ],
            selected: {m.diameterMode},
            onSelectionChanged: (v) => guard(() => repo.setField('measurements', m.id, 'diameter_mode', v.first)),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.info_outline),
          onPressed: () => showDialog(context: context, builder: (c) => AlertDialog(content: Text(l.measurePointInfo))),
        ),
      ]),
      for (final (i, s) in st.stems.indexed)
        Row(key: ValueKey(s.id), children: [
          Expanded(child: AutoField(table: 'stems', rowId: s.id, column: 'value', label: l.stem(i + 1), initial: s.value, required: true)),
          IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => guard(() => repo.deleteRow('stems', s.id))),
        ]),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          icon: const Icon(Icons.add),
          label: Text(l.addStem),
          onPressed: () async {
            final v = await _askNumber(context, m.diameterMode == 'diameter' ? l.modeDiameter : l.modeCircumference);
            if (v != null) await guard(() => repo.addStem(m.id, v).then((_) {}));
          },
        ),
      ),
      if (e.diameterCm != null)
        ListTile(
          dense: true,
          title: Text('$point ${fmtNum(e.diameterCm)} cm · LBDS ${fmtNum(e.lbdsCm2)} cm²'),
        ),
      if (e.excluded) Text(l.wBelowMinDiameter, style: TextStyle(color: Theme.of(context).colorScheme.error)),
    ]);
  }
}

Future<double?> _askNumber(BuildContext context, String label) {
  final c = TextEditingController();
  final l = L.of(context);
  return showDialog<double>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(label),
      content: TextField(controller: c, autofocus: true, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        FilledButton(
          onPressed: () {
            final v = parseNum(c.text);
            Navigator.pop(ctx, (v == null || v.isNaN || v <= 0) ? null : v);
          },
          child: Text(l.save),
        ),
      ],
    ),
  );
}
