import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../data/db.dart';
import '../data/repo.dart';
import '../l10n/gen/app_localizations.dart';
import 'plot_page.dart';
import 'report_page.dart';
import 'widgets/gps_wait.dart';
import 'widgets/name_dialog.dart';

class PeriodPage extends StatelessWidget {
  final String periodId;
  const PeriodPage({super.key, required this.periodId});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = L.of(context);
    return FutureBuilder(
      future: s.repo.settingsOfPeriod(periodId),
      builder: (context, snap) {
        final set = snap.data;
        if (set == null) return const Scaffold(body: SizedBox.shrink());
        return Scaffold(
      appBar: AppBar(title: Text(set.isFhm ? l.cluster : l.block), actions: [
        TextButton.icon(
          icon: const Icon(Icons.summarize_outlined),
          label: Text(l.report),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReportPage(periodId: periodId))),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        tooltip: l.add,
        onPressed: () async {
          final n = await askName(context, set.isFhm ? l.clusterCode : l.blockCode);
          if (n == null || !context.mounted) return;
          if (set.isFhm) {
            // Pengamat berdiri di pusat Subplot 1; posisi Subplot 2–4 dihitung.
            await withGpsDialog(context, (pos) => s.repo.createCluster(periodId, n, lat: pos?.lat, lon: pos?.lon, accuracyM: pos?.accuracyM));
          } else {
            await s.repo.createPlot(periodId, n);
          }
        },
        child: const Icon(Icons.add),
      ),
      body: RowList<Plot>(
        stream: (s.db.select(s.db.plots)..where((x) => x.periodId.equals(periodId))).watch(),
        item: (c, p) => ListTile(
          title: Text(p.code),
          trailing: PlotBadge(plotId: p.id),
          onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => PlotPage(plotId: p.id))),
        ),
      ),
    );
      },
    );
  }
}

/// Skor plot + status SEMENTARA/FINAL.
class PlotBadge extends StatelessWidget {
  final String plotId;
  const PlotBadge({super.key, required this.plotId});

  Future<(bool, double?)> _load(Repo repo) async => (await repo.isPlotFinal(plotId), (await repo.scorePlotOf(plotId)).plotTotal);

  @override
  Widget build(BuildContext context) {
    final repo = AppScope.of(context).repo;
    final l = L.of(context);
    return FutureBuilder<(bool, double?)>(
      future: _load(repo),
      builder: (c, snap) {
        if (!snap.hasData) return const SizedBox.shrink();
        final (fin, total) = snap.data!;
        return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(total == null ? l.noScore : total.toStringAsFixed(1)),
          Text(fin ? l.finalLabel : l.provisional, style: Theme.of(c).textTheme.labelSmall),
        ]);
      },
    );
  }
}
