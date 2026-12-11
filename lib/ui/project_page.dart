import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/db.dart';
import '../data/settings.dart';
import '../l10n/gen/app_localizations.dart';
import 'period_page.dart';
import 'widgets/fields.dart';
import 'widgets/name_dialog.dart';

class ProjectPage extends StatelessWidget {
  final String projectId;
  const ProjectPage({super.key, required this.projectId});

  Future<void> _editSettings(BuildContext context, ProjectSettings cur) async {
    final l = L.of(context);
    final repo = AppScope.of(context).repo;
    final stems = TextEditingController(text: '${cur.maxStems}');
    var method = cur.crownMethod;
    final radius = TextEditingController(text: fmtNum(cur.radiusM)), minD = TextEditingController(text: fmtNum(cur.minDiameterCm));
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(l.settings),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: stems, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.maxStems)),
            if (!cur.isFhm)
              TextField(controller: radius, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: l.plotRadius)),
            TextField(controller: minD, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: l.minDiameter)),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: [ButtonSegment(value: 'lux', label: Text(l.crownLux)), ButtonSegment(value: 'densiometer', label: Text(l.crownDensio))],
              selected: {method},
              onSelectionChanged: (v) => set(() => method = v.first),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.save)),
          ],
        ),
      ),
    );
    if (ok != true) return;
    final n = int.tryParse(stems.text);
    final r = parseNum(radius.text), d = parseNum(minD.text);
    await repo.updateSettings(projectId, ProjectSettings(
        maxStems: (n == null || n < 1) ? cur.maxStems : n,
        luxGapSec: cur.luxGapSec,
        weatherRemindMin: cur.weatherRemindMin,
        crownMethod: method,
        method: cur.method,
        radiusM: (r != null && r > 0) ? r : cur.radiusM,
        minDiameterCm: (d != null && d >= 0) ? d : cur.minDiameterCm));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = L.of(context);
    return StreamBuilder<Project>(
      stream: (s.db.select(s.db.projects)..where((p) => p.id.equals(projectId))).watchSingle(),
      builder: (c, snap) {
        final p = snap.data;
        if (p == null) return const Scaffold(body: SizedBox.shrink());
        final set = ProjectSettings.fromJson(p.settingsJson);
        return Scaffold(
          appBar: AppBar(title: Text(p.name)),
          floatingActionButton: FloatingActionButton(
            tooltip: l.add,
            onPressed: () async {
              final n = await askName(c, l.periodName);
              if (n != null) await s.repo.createPeriod(projectId, n);
            },
            child: const Icon(Icons.add),
          ),
          body: Column(children: [
            ListTile(
              leading: Icon(p.locked ? Icons.lock_outline : Icons.tune),
              title: Text(l.settings),
              subtitle: Text('${set.isFhm ? l.methodFhm : l.methodReklamasi} · r ${fmtNum(set.radiusM)} m · '
                  '${l.minDiameter}: ${fmtNum(set.minDiameterCm)}\n'
                  '${l.maxStems}: ${set.maxStems} · ${l.crownMethod}: '
                  '${set.crownMethod == 'lux' ? l.crownLux : l.crownDensio}'
                  '${p.locked ? '\n${l.settingsLocked}' : ''}'),
              trailing: p.locked ? null : TextButton(onPressed: () => _editSettings(c, set), child: Text(l.edit)),
            ),
            const Divider(),
            Expanded(
              child: RowList<Period>(
                stream: (s.db.select(s.db.periods)..where((x) => x.projectId.equals(projectId))).watch(),
                item: (c, pe) => ListTile(
                  title: Text(pe.name),
                  onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => PeriodPage(periodId: pe.id))),
                ),
              ),
            ),
          ]),
        );
      },
    );
  }
}
