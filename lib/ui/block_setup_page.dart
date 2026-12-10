import 'dart:math';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../app.dart';
import '../core/transect.dart';
import '../data/repo.dart';
import '../data/settings.dart';
import '../io/boundary.dart';
import '../l10n/gen/app_localizations.dart';
import 'map/cached_tiles.dart';
import 'theme.dart';
import 'widgets/fields.dart';

/// Metode reklamasi: batas blok + jarak a × b → titik pusat plot pada transek (PRD §6.0).
class BlockSetupPage extends StatefulWidget {
  final String plotId;
  const BlockSetupPage({super.key, required this.plotId});
  @override
  State<BlockSetupPage> createState() => _BlockSetupPageState();
}

class _BlockSetupPageState extends State<BlockSetupPage> {
  final _a = TextEditingController(text: '32'), _b = TextEditingController(text: '32'), _az = TextEditingController(text: '90');
  List<(double, double)> _polygon = const [];
  ProjectSettings? _settings;

  /// Awal acak (pecahan dari a dan b), tetap selama halaman terbuka agar pratinjau = hasil.
  final _start = (Random().nextDouble(), Random().nextDouble());

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_settings == null) _load();
  }

  Future<void> _load() async {
    final s = AppScope.of(context);
    final settings = await s.repo.settingsOfPlot(widget.plotId);
    final plot = await (s.db.select(s.db.plots)..where((p) => p.id.equals(widget.plotId))).getSingle();
    if (!mounted) return;
    setState(() {
      _settings = settings;
      _polygon = Repo.boundaryOf(plot);
      if (plot.gridA != null) _a.text = fmtNum(plot.gridA);
      if (plot.gridB != null) _b.text = fmtNum(plot.gridB);
      if (plot.gridAzimuth != null) _az.text = fmtNum(plot.gridAzimuth);
    });
  }

  Future<void> _setPolygon(List<(double, double)> p) async {
    await AppScope.of(context).repo.setBoundary(widget.plotId, p);
    if (mounted) setState(() => _polygon = p);
  }

  Future<void> _import() async {
    try {
      final bytes = await AppScope.of(context).io.pickFile();
      if (bytes == null) return;
      await _setPolygon(parseBoundary('', bytes));
    } on FormatException catch (e) {
      if (mounted) showError(context, StateError(e.message));
    }
  }

  Future<void> _draw() async {
    final r = await Navigator.push<List<(double, double)>>(context, MaterialPageRoute(builder: (_) => const BoundaryDrawPage()));
    if (r != null && mounted) await _setPolygon(r);
  }

  /// Titik hasil parameter sekarang; pesan galat bila parameter tidak sah.
  (List<(double, double)>?, String?) _points() {
    final a = parseNum(_a.text), b = parseNum(_b.text), az = parseNum(_az.text) ?? 0;
    if (a == null || b == null || a.isNaN || b.isNaN || az.isNaN) return (null, L.of(context).invalidNumber);
    try {
      return (
        transectPoints(_polygon,
            a: a, b: b, azimuthDeg: az, startA: _start.$1 * a, startB: _start.$2 * b,
            minSpacing: (2 * _settings!.radiusM).ceilToDouble()),
        null
      );
    } on ArgumentError catch (e) {
      return (null, '${e.message}');
    }
  }

  Future<void> _create(List<(double, double)> points) async {
    try {
      await AppScope.of(context).repo.createPlannedUnits(widget.plotId, points,
          a: parseNum(_a.text)!, b: parseNum(_b.text)!, azimuthDeg: parseNum(_az.text) ?? 0);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final settings = _settings;
    if (settings == null) return const Scaffold(body: SizedBox.shrink());
    final (points, error) = _polygon.isEmpty ? (null, null) : _points();
    final area = polygonAreaM2(_polygon);
    final intensity = points == null ? 0.0 : samplingIntensityPct(points.length, settings.unitAreaM2, area);
    final bad = TextStyle(color: Theme.of(context).colorScheme.error);
    Widget field(TextEditingController c, String label) => TextField(
          controller: c,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: label),
          onChanged: (_) => setState(() {}),
        );
    return Scaffold(
      appBar: AppBar(title: Text(l.blockSetup)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        OutlinedButton(onPressed: _import, child: Text(l.importBoundary)),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: _draw, child: Text(l.drawBoundary)),
        const SizedBox(height: 16),
        field(_a, l.gridA),
        field(_b, l.gridB),
        field(_az, l.gridAzimuth),
        const SizedBox(height: 16),
        if (_polygon.isEmpty) Text(l.noBoundary),
        if (error != null) Text(error, style: bad),
        if (points != null) ...[
          Text(l.gridPreview(points.length, fmtNum(area / 10000, 2), fmtNum(intensity, 1)),
              style: Theme.of(context).textTheme.titleMedium),
          if (intensity < 10) Text(l.lowIntensity, style: bad),
          const SizedBox(height: 12),
          FilledButton(onPressed: points.isEmpty ? null : () => _create(points), child: Text(l.createPlots)),
        ],
      ]),
    );
  }
}

/// Gambar batas blok: ketuk peta untuk menambah sudut.
class BoundaryDrawPage extends StatefulWidget {
  final TileProvider? tiles;
  const BoundaryDrawPage({super.key, this.tiles});
  @override
  State<BoundaryDrawPage> createState() => _BoundaryDrawPageState();
}

class _BoundaryDrawPageState extends State<BoundaryDrawPage> {
  final _points = <LatLng>[];
  LatLng? _center;
  bool _located = false;
  late final TileProvider _tiles =
      widget.tiles ?? CachedTileProvider(() async => '${(await getApplicationDocumentsDirectory()).path}/tiles');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_located) _locate();
  }

  Future<void> _locate() async {
    final pos = await AppScope.of(context).location.current();
    if (mounted) {
      setState(() {
        _located = true;
        if (pos != null) _center = LatLng(pos.lat, pos.lon);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.drawBoundary), actions: [
        TextButton(onPressed: _points.isEmpty ? null : () => setState(_points.removeLast), child: Text(l.undo)),
        TextButton(
          onPressed: _points.length < 3 ? null : () => Navigator.pop(context, [for (final p in _points) (p.latitude, p.longitude)]),
          child: Text(l.save),
        ),
      ]),
      body: !_located
          ? const Center(child: CircularProgressIndicator())
          : Column(children: [
              Padding(padding: const EdgeInsets.all(8), child: Text(l.drawHint)),
              Expanded(
                child: FlutterMap(
                  options: MapOptions(
                    // Tanpa GPS: tampilkan Indonesia, pengguna memperbesar sendiri.
                    initialCenter: _center ?? const LatLng(-2.5, 118),
                    initialZoom: _center == null ? 4 : 17,
                    maxZoom: 19,
                    onTap: (_, p) => setState(() => _points.add(p)),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'id.fhmtagger.fhm_tagger',
                      tileProvider: _tiles,
                      maxNativeZoom: 19,
                    ),
                    if (_points.length > 1)
                      PolygonLayer(polygons: [
                        Polygon(points: _points, borderColor: Fhm.forest, borderStrokeWidth: 3, color: const Color(0x331F4D2B)),
                      ]),
                    MarkerLayer(markers: [
                      for (final p in _points)
                        Marker(point: p, width: 14, height: 14, child: const DecoratedBox(decoration: BoxDecoration(color: Fhm.tape, shape: BoxShape.circle))),
                    ]),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: ColoredBox(
                        color: Color(0xCCFFFFFF),
                        child: Padding(padding: EdgeInsets.all(3), child: Text('© OpenStreetMap contributors', style: TextStyle(fontSize: 11))),
                      ),
                    ),
                  ],
                ),
              ),
            ]),
    );
  }
}
