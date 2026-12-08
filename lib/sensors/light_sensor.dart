import 'dart:async';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:light/light.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Satu bacaan sensor cahaya HP (lux); null bila tidak ada sensor / gagal.
Future<double?> readLightOnce({Duration timeout = const Duration(seconds: 3)}) async {
  try {
    final v = await Light().lightSensorStream.first.timeout(timeout);
    return v.toDouble();
  } catch (_) {
    return null;
  }
}

/// Ambil foto kamera dan simpan di folder aplikasi; null bila dibatalkan.
Future<String?> takePhoto() async {
  try {
    final x = await ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 85, maxWidth: 2000);
    if (x == null) return null;
    final dir = Directory('${(await getApplicationDocumentsDirectory()).path}/photos');
    await dir.create(recursive: true);
    final path = '${dir.path}/${const Uuid().v4()}.jpg';
    await File(x.path).copy(path);
    return path;
  } catch (_) {
    return null;
  }
}
