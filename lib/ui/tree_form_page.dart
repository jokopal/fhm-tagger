import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/repo.dart';
import '../l10n/gen/app_localizations.dart';
import 'tree/crown_section.dart';
import 'tree/damage_section.dart';
import 'tree/identity_section.dart';
import 'tree/size_section.dart';

String missingLabel(L l, String key) => switch (key) {
      'heightM' => l.fHeight,
      'crownBaseM' => l.fCrownBase,
      'stems' => l.fStems,
      'dieback' => l.fDieback,
      'radii' => l.fRadii,
      'lux' => l.fLux,
      'densioSpots' => l.fDensio,
      'deathCause' => l.fDeathCause,
      _ => key,
    };

/// Form satu pohon: semua kolom langsung tersimpan; hasil dihitung ulang tiap perubahan.
class TreeFormPage extends StatelessWidget {
  final String measurementId;
  const TreeFormPage({super.key, required this.measurementId});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = L.of(context);
    final trigger = s.db.tableUpdates(TableUpdateQuery.onAllTables([s.db.measurements, s.db.stems, s.db.damagePoints]));
    return StreamBuilder(
      stream: trigger,
      builder: (c, _) => FutureBuilder<TreeState>(
        future: s.repo.treeState(measurementId),
        builder: (c, snap) {
          final st = snap.data;
          if (st == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
          final alive = st.m.status == 'alive';
          return Scaffold(
            appBar: AppBar(title: Text(l.treeTitle(st.m.tagNo))),
            body: ListView(padding: const EdgeInsets.all(12), children: [
              if (st.eval.missing.isNotEmpty)
                Card(
                  color: Theme.of(c).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(l.missingFields(st.eval.missing.map((k) => missingLabel(l, k)).join(', '))),
                  ),
                ),
              IdentitySection(st: st),
              if (alive) SizeSection(st: st),
              ...extraSections(st),
            ]),
          );
        },
      ),
    );
  }
}

/// Bagian 3–4: hanya pohon hidup.
List<Widget> extraSections(TreeState st) => st.m.status == 'alive' ? [DamageSection(st: st), CrownSection(st: st)] : const [];
