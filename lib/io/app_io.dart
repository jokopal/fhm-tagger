
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Operasi berkas & bagikan; diganti versi palsu di test.
class AppIo {
  final Future<void> Function(List<String> paths, String subject) share;
  final Future<List<int>?> Function() pickFile;
  final Future<String> Function() tempDir;
  final Future<String> Function() photoDir;
  const AppIo({required this.share, required this.pickFile, required this.tempDir, required this.photoDir});

  factory AppIo.platform() => AppIo(
        share: (paths, subject) async {
          await SharePlus.instance.share(ShareParams(files: [for (final p in paths) XFile(p)], subject: subject));
        },
        pickFile: () async {
          final r = await FilePicker.pickFiles(type: FileType.any);
          if (r.isEmpty) return null;
          return await r.single.readAsBytes();
        },
        tempDir: () async => (await getTemporaryDirectory()).path,
        photoDir: () async => '${(await getApplicationDocumentsDirectory()).path}/photos',
      );
}
