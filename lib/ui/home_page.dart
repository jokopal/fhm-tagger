import 'package:material_ui/material_ui.dart';

import '../app.dart';
import 'package:drift/drift.dart' show OrderingTerm;

import '../data/db.dart';
import '../l10n/gen/app_localizations.dart';
import 'guide_page.dart';
import 'import_flow.dart';
import 'project_page.dart';
import 'widgets/name_dialog.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _add(BuildContext context) async {
    final l = L.of(context);
    final s = AppScope.of(context);
    final name = TextEditingController(), inst = TextEditingController();
    var preset = false;
    var method = 'reklamasi';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(l.projectName),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: name, autofocus: true, decoration: InputDecoration(labelText: l.projectName)),
            TextField(controller: inst, decoration: InputDecoration(labelText: l.institution)),
            DropdownButtonFormField<String>(
              initialValue: method,
              decoration: InputDecoration(labelText: l.methodTitle),
              items: [
                DropdownMenuItem(value: 'reklamasi', child: Text(l.methodReklamasi)),
                DropdownMenuItem(value: 'fhm', child: Text(l.methodFhm)),
              ],
              onChanged: (v) => method = v ?? method,
            ),
            CheckboxListTile(value: preset, title: Text(l.presetNickel), onChanged: (v) => set(() => preset = v ?? false)),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, name.text.trim().isNotEmpty), child: Text(l.save)),
          ],
        ),
      ),
    );
    if (ok != true) return;
    await s.repo.createProject(
        name: name.text.trim(),
        institution: inst.text.trim().isEmpty ? null : inst.text.trim(),
        preset: preset ? 'reklamasi_nikel' : 'none',
        method: method);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(L.of(context).projects), actions: [
        IconButton(
          tooltip: L.of(context).guide,
          icon: const Icon(Icons.menu_book_outlined),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GuidePage())),
        ),
        IconButton(tooltip: L.of(context).importPackage, icon: const Icon(Icons.file_open_outlined), onPressed: () => importFlow(context)),
        TextButton(onPressed: () => askName(context, L.of(context).observerName, initial: s.profile.value ?? '').then((n) {
              if (n != null) s.profile.save(n);
            }), child: Text(s.profile.value ?? '')),
      ]),
      floatingActionButton: FloatingActionButton(tooltip: L.of(context).add, onPressed: () => _add(context), child: const Icon(Icons.add)),
      body: RowList<Project>(
        stream: (s.db.select(s.db.projects)..orderBy([(p) => OrderingTerm.desc(p.createdAt)])).watch(),
        item: (c, p) => ListTile(
          title: Text(p.name),
          subtitle: p.institution == null ? null : Text(p.institution!),
          trailing: p.locked ? const Icon(Icons.lock_outline, size: 18) : null,
          onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => ProjectPage(projectId: p.id))),
        ),
      ),
    );
  }
}
