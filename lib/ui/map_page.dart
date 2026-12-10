import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../app.dart';
import '../core/scoring.dart';
import '../data/db.dart';
import '../data/repo.dart';
import 'theme.dart';
import '../l10n/gen/app_localizations.dart';
import '../report/tables.dart' show healthName;
import 'map/cached_tiles.dart';

/// Warna titik PU per kelas kesehatan (abu-abu = belum berskor).
Color classColor(HealthClass? c) => switch (c) {
      HealthClass.sangatRendah => const Color(0xFFD32F2F),
      HealthClass.rendah => const Color(0xFFF57C00),
      HealthClass.sedang => const Color(0xFFFBC02D),
      HealthClass.tinggi => const Color(0xFF7CB342),
      HealthClass.sangatTinggi => const Color(0xFF1B5E20),
      null => const Color(0xFF9E9E9E),
    };

class MapPage extends StatefulWidget {
  final String plotId;
  final TileProvider? tiles;
  const MapPage({super.key, required this.plotId, this.tiles});
  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  List<Pu>? _pus;
  Map<String, HealthClass?> _cls = {};
  LatLng? _me, _ref;
  List<LatLng> _boundary = const [];
  bool _located = false;
  late final TileProvider _tiles =
      widget.tiles ?? CachedTileProvider(() async => '${(await getApplicationDocumentsDirectory()).path}/tiles');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_pus == null) _load();
  }

  Future<void> _load() async {
    final s = AppScope.of(context);
    final pus = await (s.db.select(s.db.pus)..where((p) => p.plotId.equals(widget.plotId))).get();
    var cls = <String, HealthClass?>{};
    try {
      final sc = await s.repo.scorePlotOf(widget.plotId);
      cls = {for (final e in sc.pus.entries) e.key: e.value.cls};
    } catch (_) {}
    final plot = await (s.db.select(s.db.plots)..where((p) => p.id.equals(widget.plotId))).getSingleOrNull();
    if (mounted) {
      setState(() {
        _pus = pus.where((p) => p.lat != null && p.lon != null).toList();
        _cls = cls;
        if (plot != null) _boundary = [for (final p in Repo.boundaryOf(plot)) LatLng(p.$1, p.$2)];
        if (plot?.refLat != null && plot?.refLon != null) _ref = LatLng(plot!.refLat!, plot.refLon!);
      });
    }
    final pos = await s.location.current();
    if (mounted) {
      setState(() {
        _located = true;
        if (pos != null) _me = LatLng(pos.lat, pos.lon);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final pus = _pus;
    // Pusat peta: PU ber-GPS; bila belum ada, titik acuan plot atau posisi pengguna
    // (agar ubin bisa dilihat & tersimpan sebelum PU pertama dibuat).
    final anchors = pus == null
        ? const <LatLng>[]
        : _boundary.isNotEmpty
            ? _boundary
            : pus.isNotEmpty
            ? [for (final p in pus) LatLng(p.lat!, p.lon!)]
            : [?(_ref ?? _me)];
    final waiting = pus == null || (pus.isEmpty && _ref == null && !_located);
    return Scaffold(
      appBar: AppBar(title: Text(l.map)),
      body: waiting
          ? const Center(child: CircularProgressIndicator())
          : anchors.isEmpty
              ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(l.noGpsPu, textAlign: TextAlign.center)))
              : FlutterMap(
                  options: MapOptions(
                    initialCameraFit: CameraFit.coordinates(
                      coordinates: anchors,
                      padding: const EdgeInsets.all(48),
                      maxZoom: anchors.length == 1 ? 17 : 18,
                    ),
                    maxZoom: 19,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'id.fhmtagger.fhm_tagger',
                      tileProvider: _tiles,
                      maxNativeZoom: 19,
                    ),
                    if (_boundary.isNotEmpty)
                      PolygonLayer(polygons: [
                        Polygon(points: _boundary, borderColor: Fhm.ink, borderStrokeWidth: 2, color: const Color(0x141F4D2B)),
                      ]),
                    MarkerLayer(markers: [
                      for (final p in pus)
                        Marker(
                          point: LatLng(p.lat!, p.lon!),
                          width: 44,
                          height: 44,
                          child: Tooltip(
                            message: 'PU ${p.code} · ${healthName(_cls[p.code])}',
                            child: CircleAvatar(
                              key: ValueKey('pu-${p.code}'),
                              backgroundColor: p.skipReason != null ? Fhm.laterite : (p.planned ? Fhm.pencil : classColor(_cls[p.code])),
                              child: Text(p.skipReason != null ? '×' : p.code, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                      if (_me != null)
                        Marker(point: _me!, width: 24, height: 24, child: const Icon(Icons.my_location, key: ValueKey('me'), color: Colors.blue)),
                    ]),
                    const Scalebar(alignment: Alignment.bottomLeft),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: ColoredBox(
                        color: Color(0xCCFFFFFF),
                        child: Padding(padding: EdgeInsets.all(3), child: Text('© OpenStreetMap contributors', style: TextStyle(fontSize: 11))),
                      ),
                    ),
                  ],
                ),
    );
  }
}
