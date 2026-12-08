import 'dart:convert';

/// Pengaturan metode per proyek (PRD §5). Dikunci setelah pohon pertama.
class ProjectSettings {
  final int maxStems;
  final int luxGapSec;
  final int weatherRemindMin;

  /// 'lux' atau 'densiometer'.
  final String crownMethod;

  const ProjectSettings({this.maxStems = 10, this.luxGapSec = 60, this.weatherRemindMin = 30, this.crownMethod = 'lux'});

  String toJson() => jsonEncode({
        'maxStems': maxStems,
        'luxGapSec': luxGapSec,
        'weatherRemindMin': weatherRemindMin,
        'crownMethod': crownMethod,
      });

  factory ProjectSettings.fromJson(String s) {
    final m = (s.isEmpty ? <String, dynamic>{} : jsonDecode(s)) as Map<String, dynamic>;
    const d = ProjectSettings();
    return ProjectSettings(
      maxStems: m['maxStems'] as int? ?? d.maxStems,
      luxGapSec: m['luxGapSec'] as int? ?? d.luxGapSec,
      weatherRemindMin: m['weatherRemindMin'] as int? ?? d.weatherRemindMin,
      crownMethod: m['crownMethod'] as String? ?? d.crownMethod,
    );
  }
}
