import 'dart:convert';

import 'package:xml/xml.dart';

/// Poligon batas blok [(lat, lon)] dari KML atau GeoJSON (cincin luar poligon pertama).
List<(double, double)> parseBoundary(String fileName, List<int> bytes) {
  try {
    final text = utf8.decode(bytes).replaceFirst('﻿', '').trim();
    final ring = text.startsWith('<') ? _kml(text) : _geojson(jsonDecode(text));
    if (ring.length > 1 && ring.first == ring.last) ring.removeLast();
    if (ring.length < 3 || ring.any((p) => p.$1.abs() > 90 || p.$2.abs() > 180)) {
      throw const FormatException('Poligon tidak valid');
    }
    return ring;
  } catch (_) {
    throw const FormatException('Berkas tidak berisi poligon KML/GeoJSON yang bisa dibaca');
  }
}

List<(double, double)> _kml(String text) {
  final polygon = XmlDocument.parse(text).findAllElements('Polygon').first;
  final coords = polygon.findAllElements('coordinates').first.innerText.trim();
  return [
    for (final t in coords.split(RegExp(r'\s+')))
      (double.parse(t.split(',')[1]), double.parse(t.split(',')[0])),
  ];
}

List<(double, double)> _geojson(dynamic j) {
  Map<String, dynamic>? find(dynamic n) {
    if (n is! Map<String, dynamic>) return null;
    if (n['type'] == 'Polygon' || n['type'] == 'MultiPolygon') return n;
    if (n['type'] == 'Feature') return find(n['geometry']);
    for (final f in (n['features'] ?? n['geometries'] ?? const []) as List) {
      final r = find(f);
      if (r != null) return r;
    }
    return null;
  }

  final g = find(j)!;
  final rings = g['type'] == 'Polygon' ? g['coordinates'] : (g['coordinates'] as List).first;
  return [
    for (final c in (rings as List).first as List) ((c[1] as num).toDouble(), (c[0] as num).toDouble()),
  ];
}
