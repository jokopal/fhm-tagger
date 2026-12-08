import 'package:flutter/services.dart' show rootBundle;
import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../l10n/gen/app_localizations.dart';
import '../report/exporter.dart';
import 'widgets/fields.dart';

class ReportPage extends StatefulWidget {
  final String periodId;
  const ReportPage({super.key, required this.periodId});
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  bool _busy = false;

  Future<void> _run(ExportKind k) async {
    final s = AppScope.of(context);
    setState(() => _busy = true);
    try {
      final path = await exportFile(s.repo, widget.periodId, k, await s.io.tempDir(), loadFont: rootBundle.load);
      await s.io.share([path], path.split(RegExp(r'[\\/]')).last);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final items = [
      (ExportKind.pdf, Icons.picture_as_pdf_outlined, l.exportPdf, null),
      (ExportKind.xlsx, Icons.table_chart_outlined, l.exportXlsx, null),
      (ExportKind.csv, Icons.description_outlined, l.exportCsv, null),
      (ExportKind.shp, Icons.map_outlined, l.exportShp, null),
      (ExportKind.fhmt, Icons.backup_outlined, l.exportPackage, l.exportPackageHint),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l.reportTitle)),
      body: Stack(children: [
        ListView(children: [
          for (final (k, icon, label, hint) in items)
            ListTile(leading: Icon(icon), title: Text(label), subtitle: hint == null ? null : Text(hint), enabled: !_busy, onTap: () => _run(k)),
        ]),
        if (_busy) Center(child: Card(child: Padding(padding: const EdgeInsets.all(16), child: Text(l.preparing)))),
      ]),
    );
  }
}
