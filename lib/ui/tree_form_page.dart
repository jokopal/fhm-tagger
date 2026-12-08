import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/repo.dart';
import '../l10n/gen/app_localizations.dart';
import 'pu_page.dart';
import 'tree/crown_section.dart';
import 'tree/damage_section.dart';
import 'tree/identity_section.dart';
import 'tree/size_section.dart';
import 'widgets/fields.dart';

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
            appBar: AppBar(title: Text(l.treeTitle(st.m.tagNo)), actions: [
              IconButton(
                tooltip: l.deleteTree,
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  final ok = await showDialog<bool>(
                    context: c,
                    builder: (d) => AlertDialog(content: Text(l.deleteTreeConfirm), actions: [
                      TextButton(onPressed: () => Navigator.pop(d, false), child: Text(l.cancel)),
                      FilledButton(onPressed: () => Navigator.pop(d, true), child: Text(l.delete)),
                    ]),
                  );
                  if (ok != true || !c.mounted) return;
                  try {
                    await s.repo.deleteTree(measurementId);
                    if (c.mounted) Navigator.pop(c);
                  } catch (e) {
                    if (c.mounted) showError(c, e);
                  }
                },
              ),
            ]),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(children: [
                  Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(c), child: Text(l.save))),
                  const SizedBox(width: 8),
                  Expanded(child: FilledButton(onPressed: () => _saveNext(c, st.m.puId), child: Text(l.saveNext))),
                ]),
              ),
            ),
            body: ListView(padding: const EdgeInsets.all(12), children: [
              if (st.eval.missing.isNotEmpty)
                Card(
                  key: const ValueKey('missing'),
                  color: Theme.of(c).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(l.missingFields(st.eval.missing.map((k) => missingLabel(l, k)).join(', '))),
                  ),
                ),
              IdentitySection(key: const ValueKey('identity'), st: st),
              if (alive) SizeSection(key: const ValueKey('size'), st: st),
              ...extraSections(st),
            ]),
          );
        },
      ),
    );
  }
}

/// Data sudah tersimpan otomatis; buka pohon tag berikutnya di PU yang sama (PRD §7).
/// Mencegah ketukan ganda membuat dua pohon sekaligus.
bool _savingNext = false;

Future<void> _saveNext(BuildContext c, String puId) async {
  if (_savingNext) return;
  _savingNext = true;
  try {
    await _doSaveNext(c, puId);
  } finally {
    _savingNext = false;
  }
}

Future<void> _doSaveNext(BuildContext c, String puId) async {
  final s = AppScope.of(c);
  if (!await PuPage.ensureWeather(c, puId) || !c.mounted) return;
  try {
    final existing = await (s.db.select(s.db.measurements)..where((m) => m.puId.equals(puId))).get();
    final id = await s.repo.createMeasurement(puId, nextTagNo(existing));
    if (c.mounted) await Navigator.pushReplacement(c, MaterialPageRoute(builder: (_) => TreeFormPage(measurementId: id)));
  } catch (e) {
    if (c.mounted) showError(c, e);
  }
}

/// Bagian 3–4: hanya pohon hidup.
List<Widget> extraSections(TreeState st) => st.m.status == 'alive'
    ? [DamageSection(key: const ValueKey('damage'), st: st), CrownSection(key: const ValueKey('crown'), st: st)]
    : const [];
