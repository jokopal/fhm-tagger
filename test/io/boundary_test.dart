import 'dart:convert';

import 'package:fhm_tagger/core/transect.dart';
import 'package:fhm_tagger/io/boundary.dart';
import 'package:flutter_test/flutter_test.dart';

const kml = '''<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2"><Document><Placemark><Polygon><outerBoundaryIs><LinearRing><coordinates>
122.100,-3.500,0 122.101,-3.500,0 122.101,-3.499,0 122.100,-3.499,0 122.100,-3.500,0
</coordinates></LinearRing></outerBoundaryIs></Polygon></Placemark></Document></kml>''';

const geojson = '{"type":"FeatureCollection","features":[{"type":"Feature","geometry":{"type":"Polygon",'
    '"coordinates":[[[122.100,-3.500],[122.101,-3.500],[122.101,-3.499],[122.100,-3.499],[122.100,-3.500]]]}}]}';

void main() {
  test('kml and geojson give the same polygon', () {
    final a = parseBoundary('blok.kml', utf8.encode(kml));
    final b = parseBoundary('blok.geojson', utf8.encode(geojson));
    expect(a.length, 4);
    expect(a.first, (-3.5, 122.1));
    expect(polygonAreaM2(a), closeTo(polygonAreaM2(b), 1));
  });

  test('files without a polygon are rejected', () {
    for (final bad in ['bukan berkas', '{"type":"Point","coordinates":[1,2]}', '<kml></kml>', '']) {
      expect(() => parseBoundary('x', utf8.encode(bad)), throwsFormatException, reason: bad);
    }
    expect(() => parseBoundary('x', [0xff, 0xfe, 0x00]), throwsFormatException);
  });
}
