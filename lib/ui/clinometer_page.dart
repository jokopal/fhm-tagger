import 'dart:async';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../l10n/gen/app_localizations.dart';
import '../sensors/tilt.dart';

typedef ClinoReadingResult = ClinoReading;

/// Klinometer HP: bidik puncak lalu pangkal lewat kamera belakang.
class ClinometerPage extends StatefulWidget {
  const ClinometerPage({super.key});
  @override
  State<ClinometerPage> createState() => _ClinometerPageState();
}

class _ClinometerPageState extends State<ClinometerPage> {
  CameraController? _cam;
  StreamSubscription<AccelerometerEvent>? _sub;
  double _pitch = 0;
  double? _top;
  bool _camFailed = false;

  @override
  void initState() {
    super.initState();
    _sub = accelerometerEventStream().listen((e) => setState(() => _pitch = pitchDeg(e.x, e.y, e.z)));
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cams = await availableCameras();
      final back = cams.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cams.first);
      final c = CameraController(back, ResolutionPreset.medium, enableAudio: false);
      await c.initialize();
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() => _cam = c);
    } catch (_) {
      if (mounted) setState(() => _camFailed = true);
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _cam?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.clinoAim)),
      body: Column(children: [
        Expanded(
          child: Stack(alignment: Alignment.center, children: [
            if (_cam != null) CameraPreview(_cam!) else Center(child: Text(_camFailed ? l.cameraUnavailable : '…')),
            Container(height: 2, color: Colors.red),
            Positioned(
              bottom: 16,
              child: Container(
                padding: const EdgeInsets.all(8),
                color: Colors.black54,
                child: Text('${_pitch.toStringAsFixed(1)}°', style: const TextStyle(color: Colors.white, fontSize: 32)),
              ),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(
              child: FilledButton(
                onPressed: () => setState(() => _top = _pitch),
                child: Text(_top == null ? l.lockTop : '${l.lockTop}: ${_top!.toStringAsFixed(1)}°'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _top == null ? null : () => Navigator.pop(context, clinoFromLocks(_top!, _pitch)),
                child: Text(l.lockBottom),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
