import 'package:drift/drift.dart' show OrderingTerm;
import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../core/plot_scoring.dart';
import '../core/scoring.dart';
import '../data/db.dart';
import '../l10n/gen/app_localizations.dart';
import 'block_setup_page.dart';
import 'map_page.dart';
import 'pu_page.dart';
import 'widgets/fields.dart';
import 'widgets/gps_wait.dart';
import 'widgets/name_dialog.dart';

String healthLabel(L l, HealthClass? c) => switch (c) {
      HealthClass.sangatRendah => l.clsSangatRendah,
      HealthClass.rendah => l.clsRendah,
      HealthClass.sedang => l.clsSedang,
      HealthClass.tinggi => l.clsTinggi,
      HealthClass.sangatTinggi => l.clsSangatTinggi,
      null => '-',
    };

String indicatorLabelL(L l, Indicator i) => switch (i) {
      Indicator.productivity => l.productivity,
      Indicator.damage => l.damage,
      Indicator.crown => l.crown,
    };

class PlotPage extends StatelessWidget {
  final String plotId;
  const PlotPage({super.key, required this.plotId});

  Future<void> _addPu(BuildContext context, bool fhm) async {
    final s = AppScope.of(context);
    final l = L.of(context);
    final code = await askName(context, fhm ? l.subplot : l.unitCode);
    if (code == null || !context.mounted) return;
    final id = await withGpsDialog(
        context, (pos) => s.repo.createPu(plotId, code, lat: pos?.lat, lon: pos?.lon, accuracyM: pos?.accuracyM));
    if (id != null && context.mounted) await Navigator.push(context, MaterialPageRoute(builder: (_) => PuPage(puId: id)));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final l = L.of(context);
    return FutureBuilder(
      future: s.repo.settingsOfPlot(plotId),
      builder: (context, settings) {
        final fhm = settings.data?.isFhm ?? false;
        final unit = fhm ? l.subplot : l.plotUnit;
        return StreamBuilder<Plot>(
          stream: (s.db.select(s.db.plots)..where((p) => p.id.equals(plotId))).watchSingle(),
          builder: (c, snap) {
            final plot = snap.data;
            return Scaffold(
              appBar: AppBar(title: Text('${fhm ? l.cluster : l.block} ${plot?.code ?? ''}'), actions: [
                if (!fhm && settings.hasData)
                  IconButton(
                    tooltip: l.blockSetup,
                    icon: const Icon(Icons.grid_on),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BlockSetupPage(plotId: plotId))),
                  ),
                IconButton(
                  tooltip: l.map,
                  icon: const Icon(Icons.map_outlined),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MapPage(plotId: plotId))),
                ),
                TextButton.icon(
                  icon: const Icon(Icons.calculate_outlined),
                  label: Text(l.computeScore),
                  onPressed: () => showModalBottomSheet(context: c, isScrollControlled: true, builder: (_) => ScoreSheet(plotId: plotId)),
                ),
              ]),
              floatingActionButton: FloatingActionButton(tooltip: l.add, onPressed: () => _addPu(c, fhm), child: const Icon(Icons.add)),
              body: RowList<Pu>(
                stream: (s.db.select(s.db.pus)
                      ..where((p) => p.plotId.equals(plotId))
                      ..orderBy([(p) => OrderingTerm.asc(p.code)]))
                    .watch(),
                item: (c, pu) => ListTile(
                  leading: Icon(pu.finished ? Icons.check_circle : Icons.radio_button_unchecked),
                  title: Text('$unit ${pu.code}'),
                  subtitle: Text(pu.skipReason != null
                      ? l.skippedAs(pu.skipReason!)
                      : '${pu.planned ? l.planned : pu.observer}${pu.lat == null ? '' : ' · ${pu.lat!.toStringAsFixed(5)}, ${pu.lon!.toStringAsFixed(5)}'}'),
                  onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => PuPage(puId: pu.id))),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Tabel skor PU + plot, Relatif / Absolut (PRD §6.6–6.7).
class ScoreSheet extends StatefulWidget {
  final String plotId;
  const ScoreSheet({super.key, required this.plotId});
  @override
  State<ScoreSheet> createState() => _ScoreSheetState();
}

class _ScoreSheetState extends State<ScoreSheet> {
  bool _abs = false;

  bool _fhm = false;

  Future<(PlotScore, bool, bool)> _load() async {
    final repo = AppScope.of(context).repo;
    _fhm = (await repo.settingsOfPlot(widget.plotId)).isFhm;
    await repo.freezeBaselineIfFirst(widget.plotId);
    final fin = await repo.isPlotFinal(widget.plotId);
    final hasBase = await repo.hasBaseline(widget.plotId);
    return (await repo.scorePlotOf(widget.plotId, absolute: _abs && hasBase), fin, hasBase);
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    String n(num? v) => v == null ? '-' : fmtNum(v.toDouble(), 1);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<(PlotScore, bool, bool)>(
          future: _load(),
          builder: (c, snap) {
            if (!snap.hasData) return const SizedBox(height: 120, child: Center(child: CircularProgressIndicator()));
            final (score, fin, hasBase) = snap.data!;
            return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SegmentedButton<bool>(
                segments: [ButtonSegment(value: false, label: Text(l.relative)), ButtonSegment(value: true, label: Text(l.absolute))],
                selected: {_abs},
                onSelectionChanged: (v) => setState(() => _abs = v.first),
              ),
              if (_abs && !hasBase) Padding(padding: const EdgeInsets.only(top: 8), child: Text(l.noBaseline)),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(columns: [
                  DataColumn(label: Text(_fhm ? l.subplot : l.plotUnit)),
                  DataColumn(label: Text(l.productivity)),
                  DataColumn(label: Text(l.damage)),
                  DataColumn(label: Text(l.crown)),
                  DataColumn(label: Text(l.total)),
                  DataColumn(label: Text(l.healthClass)),
                  DataColumn(label: Text(l.weakest)),
                ], rows: [
                  for (final MapEntry(:key, :value) in score.pus.entries)
                    DataRow(cells: [
                      DataCell(Text(key)),
                      DataCell(Text(n(value.sProd))),
                      DataCell(Text(n(value.sIk))),
                      DataCell(Text(n(value.sVcr))),
                      DataCell(Text(n(value.total))),
                      DataCell(Text(healthLabel(l, value.cls))),
                      DataCell(Text(value.weakest.map((i) => indicatorLabelL(l, i)).join(', '))),
                    ]),
                ]),
              ),
              const Divider(),
              if (!_fhm) _Sampling(plotId: widget.plotId),
              if (score.units < 2) Text(l.needTwoUnits, style: TextStyle(color: Theme.of(c).colorScheme.error)),
              Text('${_fhm ? l.clusterScore : l.blockScore}: ${n(score.plotTotal)} · ${healthLabel(l, score.plotClass)} · ${fin ? l.finalLabel : l.provisional}',
                  style: Theme.of(c).textTheme.titleMedium),
            ]);
          },
        ),
      ),
    );
  }
}

/// Intensitas sampling aktual blok (bila batas blok sudah diisi).
class _Sampling extends StatelessWidget {
  final String plotId;
  const _Sampling({required this.plotId});

  @override
  Widget build(BuildContext context) => FutureBuilder<(int, double, double)>(
        future: AppScope.of(context).repo.blockSampling(plotId),
        builder: (c, snap) {
          final v = snap.data;
          if (v == null || v.$2 == 0) return const SizedBox.shrink();
          final l = L.of(c);
          return Text(l.actualIntensity(v.$1, fmtNum(v.$3, 1)) + (v.$3 < 10 ? ' · ${l.lowIntensity}' : ''));
        },
      );
}
