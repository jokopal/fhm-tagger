import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

const tileUserAgent = 'FHM Tagger (id.fhmtagger.fhm_tagger)';

/// Ubin OSM disimpan di `<dir>/z/x/y.png`; offline & belum tersimpan → ubin kosong bergrid.
class CachedTileProvider extends TileProvider {
  final Future<String> Function() dir;
  CachedTileProvider(this.dir);

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      CachedTile(getTileUrl(coordinates, options), '${coordinates.z}/${coordinates.x}/${coordinates.y}.png', dir);
}

@immutable
class CachedTile extends ImageProvider<CachedTile> {
  final String url, rel;
  final Future<String> Function() dir;
  const CachedTile(this.url, this.rel, this.dir);

  @override
  Future<CachedTile> obtainKey(ImageConfiguration configuration) => SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(CachedTile key, ImageDecoderCallback decode) =>
      MultiFrameImageStreamCompleter(codec: _load(decode), scale: 1);

  Future<ui.Codec> _load(ImageDecoderCallback decode) async {
    Uint8List? bytes;
    try {
      final f = File('${await dir()}/$rel');
      bytes = await readCachedTile(f);
      if (bytes == null) {
        final r = await http.get(Uri.parse(url), headers: {'User-Agent': tileUserAgent}).timeout(const Duration(seconds: 10));
        if (r.statusCode == 200 && r.bodyBytes.isNotEmpty) {
          bytes = r.bodyBytes;
          await saveTile(f, bytes);
        }
      }
    } catch (_) {
      bytes = null;
    }
    return decode(await ui.ImmutableBuffer.fromUint8List(bytes ?? await blankTile()));
  }

  @override
  bool operator ==(Object other) => other is CachedTile && other.url == url;
  @override
  int get hashCode => url.hashCode;
}

/// Ubin tersimpan, atau null bila belum ada / rusak (0 byte, mis. penyimpanan terputus; berkas dibuang).
Future<Uint8List?> readCachedTile(File f) async {
  if (!f.existsSync()) return null;
  final b = await f.readAsBytes();
  if (b.isEmpty) {
    await f.delete();
    return null;
  }
  return b;
}

/// Tulis ke `.tmp` lalu rename: ubin tidak pernah setengah jadi.
Future<void> saveTile(File f, List<int> bytes) async {
  await f.parent.create(recursive: true);
  final t = File('${f.path}.tmp');
  await t.writeAsBytes(bytes, flush: true);
  await t.rename(f.path);
}

Uint8List? _blank;

/// Ubin 256 px abu-abu muda dengan grid 32 px.
Future<Uint8List> blankTile() async {
  if (_blank != null) return _blank!;
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  c.drawRect(const Rect.fromLTWH(0, 0, 256, 256), Paint()..color = const Color(0xFFF0F0F0));
  final line = Paint()
    ..color = const Color(0xFFCCCCCC)
    ..strokeWidth = 1;
  for (var i = 0.0; i <= 256; i += 32) {
    c.drawLine(Offset(i, 0), Offset(i, 256), line);
    c.drawLine(Offset(0, i), Offset(256, i), line);
  }
  final img = await rec.endRecording().toImage(256, 256);
  final data = await img.toByteData(format: ui.ImageByteFormat.png);
  return _blank = data!.buffer.asUint8List();
}
