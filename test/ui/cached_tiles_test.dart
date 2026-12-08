import 'dart:io';

import 'package:fhm_tagger/ui/map/cached_tiles.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tile saved atomically and empty file treated as missing', () async {
    final tmp = await Directory.systemTemp.createTemp('tiles');
    final f = File('${tmp.path}/1/2/3.png');
    expect(await readCachedTile(f), isNull);
    await saveTile(f, [1, 2, 3]);
    expect(await readCachedTile(f), [1, 2, 3]);
    expect(File('${f.path}.tmp').existsSync(), isFalse);
    // berkas terputus (0 byte) dibuang agar diunduh ulang
    await f.writeAsBytes([]);
    expect(await readCachedTile(f), isNull);
    expect(f.existsSync(), isFalse);
    await tmp.delete(recursive: true);
  });
}
