import 'dart:convert';
import 'dart:math';

/// Pengaturan metode per proyek (PRD §5, §6.0). Dikunci setelah pohon pertama.
class ProjectSettings {
  final int maxStems;
  final int luxGapSec;
  final int weatherRemindMin;

  /// 'lux' atau 'densiometer'.
  final String crownMethod;

  /// 'fhm' (klaster 4 subplot) atau 'reklamasi' (plot tunggal pada transek).
  final String method;

  /// Jari-jari unit ukur (subplot / plot), meter.
  final double radiusM;

  /// Pohon hidup di bawah diameter ini tidak dihitung.
  final double minDiameterCm;

  static const subplotRadiusM = 7.32;

  const ProjectSettings({
    this.maxStems = 10,
    this.luxGapSec = 60,
    this.weatherRemindMin = 30,
    this.crownMethod = 'lux',
    this.method = 'reklamasi',
    this.radiusM = subplotRadiusM,
    this.minDiameterCm = 0,
  });

  const ProjectSettings.fhm() : this(method: 'fhm', minDiameterCm: 12.7);

  bool get isFhm => method == 'fhm';

  /// Luas satu subplot / plot (m²).
  double get unitAreaM2 => pi * radiusM * radiusM;

  String toJson() => jsonEncode({
        'maxStems': maxStems,
        'luxGapSec': luxGapSec,
        'weatherRemindMin': weatherRemindMin,
        'crownMethod': crownMethod,
        'method': method,
        'radiusM': radiusM,
        'minDiameterCm': minDiameterCm,
      });

  factory ProjectSettings.fromJson(String s) {
    final m = (s.isEmpty ? <String, dynamic>{} : jsonDecode(s)) as Map<String, dynamic>;
    final d = m['method'] == 'fhm' ? const ProjectSettings.fhm() : const ProjectSettings();
    return ProjectSettings(
      maxStems: m['maxStems'] as int? ?? d.maxStems,
      luxGapSec: m['luxGapSec'] as int? ?? d.luxGapSec,
      weatherRemindMin: m['weatherRemindMin'] as int? ?? d.weatherRemindMin,
      crownMethod: m['crownMethod'] as String? ?? d.crownMethod,
      method: d.method,
      radiusM: d.isFhm ? subplotRadiusM : (m['radiusM'] as num?)?.toDouble() ?? d.radiusM,
      minDiameterCm: (m['minDiameterCm'] as num?)?.toDouble() ?? d.minDiameterCm,
    );
  }
}
