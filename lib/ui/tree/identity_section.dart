import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/repo.dart';
import '../../l10n/gen/app_localizations.dart';
import '../widgets/fields.dart';

const deathCauseCodes = ['001', '100', '200', '300', '400', '500', '600', '700', '800', '999'];

/// Nama kode penyebab kematian (PRD §5, ITTO hal. 12).
String deathCauseName(L l, String code) => switch (code) {
      '001' => l.death001,
      '100' => l.death100,
      '200' => l.death200,
      '300' => l.death300,
      '400' => l.death400,
      '500' => l.death500,
      '600' => l.death600,
      '700' => l.death700,
      '800' => l.death800,
      '999' => l.death999,
      _ => code,
    };

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: Text(text, style: Theme.of(context).textTheme.titleMedium),
      );
}

class IdentitySection extends StatelessWidget {
  final TreeState st;
  const IdentitySection({super.key, required this.st});

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final repo = AppScope.of(context).repo;
    final m = st.m;
    Future<void> set(String col, Object? v) async {
      try {
        await repo.setField('measurements', m.id, col, v);
      } catch (e) {
        if (context.mounted) showError(context, e);
      }
    }

    const other = '__other__';
    final speciesValue = m.speciesId ?? (m.speciesOther != null ? other : null);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(l.secIdentity),
      DropdownButtonFormField<String>(
        key: ValueKey('species-$speciesValue'),
        initialValue: speciesValue,
        decoration: InputDecoration(labelText: l.species, isDense: true),
        items: [
          for (final sp in st.species) DropdownMenuItem(value: sp.id, child: Text(sp.name)),
          DropdownMenuItem(value: other, child: Text(l.speciesOther)),
        ],
        onChanged: (v) async {
          if (v == other) {
            await set('species_id', null);
            await set('species_other', '');
          } else {
            await set('species_other', null);
            await set('species_id', v);
          }
        },
      ),
      if (speciesValue == other)
        AutoField(table: 'measurements', rowId: m.id, column: 'species_other', label: l.speciesOtherName, initial: m.speciesOther, numeric: false, emptyValue: ''),
      Row(children: [
        Expanded(child: AutoField(table: 'measurements', rowId: m.id, column: 'distance_m', label: l.distanceM, initial: m.distanceM)),
        const SizedBox(width: 12),
        Expanded(child: AutoField(table: 'measurements', rowId: m.id, column: 'azimuth_deg', label: l.azimuthDeg, initial: m.azimuthDeg)),
      ]),
      if (m.distanceM != null && m.distanceM! > st.settings.radiusM)
        Text(l.outsideRadius(fmtNum(st.settings.radiusM)), style: TextStyle(color: Theme.of(context).colorScheme.error)),
      const SizedBox(height: 12),
      SegmentedButton<String>(
        segments: [
          ButtonSegment(value: 'alive', label: Text(l.statusAlive)),
          ButtonSegment(value: 'dead', label: Text(l.statusDead)),
          ButtonSegment(value: 'missing', label: Text(l.statusMissing)),
        ],
        selected: {m.status},
        onSelectionChanged: (v) => set('status', v.first),
      ),
      if (m.status != 'alive') ...[
        DropdownButtonFormField<String>(
          initialValue: m.deathCause,
          decoration: InputDecoration(labelText: l.deathCause, isDense: true),
          items: [for (final c in deathCauseCodes) DropdownMenuItem(value: c, child: Text('$c – ${deathCauseName(l, c)}'))],
          onChanged: (v) => set('death_cause', v),
        ),
        AutoField(table: 'measurements', rowId: m.id, column: 'note', label: l.note, initial: m.note, numeric: false),
      ],
    ]);
  }
}
