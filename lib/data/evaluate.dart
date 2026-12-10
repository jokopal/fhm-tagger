import '../core/crown.dart';
import '../core/damage.dart';
import '../core/diameter.dart';
import '../core/pu_summary.dart';
import 'db.dart';
import 'settings.dart';

/// Hasil evaluasi satu pohon dari baris DB (dipakai form & skor plot).
///
/// `missing` dan `warnings` berisi kunci l10n. Peringatan per titik berbentuk
/// `<kunci>:<idx>`; kesalahan masukan berbentuk `error:<pesan>`.
class TreeEval {
  final TreeResult? result;
  final List<String> missing;
  final List<String> warnings;
  final MeasurePoint? point;
  final double? diameterCm, lbdsCm2, ik, lcr, transparency, density, crownDiameter;
  final List<int>? crownClasses;
  final int? vcr;
  final List<PointResult?> points;

  /// Di bawah diameter minimum metode: tidak ikut indikator maupun mortalitas.
  final bool excluded;

  const TreeEval({
    this.result,
    this.missing = const [],
    this.warnings = const [],
    this.point,
    this.diameterCm,
    this.lbdsCm2,
    this.ik,
    this.lcr,
    this.transparency,
    this.density,
    this.crownDiameter,
    this.crownClasses,
    this.vcr,
    this.points = const [],
    this.excluded = false,
  });

  /// Ada yang menghalangi PU ditandai selesai.
  bool get blocking =>
      missing.isNotEmpty ||
      warnings.any((w) => w.startsWith('error:') || w.startsWith('noteRequired') || w == 'note999');
}

TreeEval evaluateMeasurement(
  Measurement m,
  List<Stem> stems,
  List<DamagePointRow> pts,
  Map<String, DamageType> types,
  ProjectSettings s,
) {
  final missing = <String>[];
  final warnings = <String>[];
  final status = TreeStatus.values.byName(m.status);

  if (status != TreeStatus.alive) {
    if (m.deathCause == null || m.deathCause!.isEmpty) missing.add('deathCause');
    if (m.deathCause == '999' && (m.note == null || m.note!.trim().isEmpty)) warnings.add('note999');
    return TreeEval(
      missing: missing,
      warnings: warnings,
      result: missing.isEmpty ? TreeResult(status: status, deathCause: m.deathCause) : null,
    );
  }

  T? guard<T>(T Function() f) {
    try {
      return f();
    } on ArgumentError catch (e) {
      warnings.add('error:${e.message}');
      return null;
    }
  }

  // Ukuran
  if (m.heightM == null) missing.add('heightM');
  if (m.crownBaseM == null) missing.add('crownBaseM');
  if (stems.isEmpty) missing.add('stems');
  final point = (!s.isFhm && m.measurePoint != null)
      ? MeasurePoint.values.byName(m.measurePoint!)
      : m.heightM == null
          ? null
          : guard(() => measurePointForHeight(m.heightM!));
  final diameter = stems.isEmpty
      ? null
      : guard(() {
          final ds = (stems.toList()..sort((a, b) => a.idx.compareTo(b.idx)))
              .map((e) => m.diameterMode == 'circumference' ? diameterFromCircumference(e.value) : e.value)
              .toList();
          return ds.length == 1 ? ds.single : combinedDiameter(ds);
        });
  final lbds = diameter == null ? null : guard(() => lbdsCm2(diameter));
  if (diameter != null && diameter < s.minDiameterCm) {
    return TreeEval(excluded: true, warnings: [...warnings, 'belowMinDiameter'], point: point, diameterCm: diameter, lbdsCm2: lbds);
  }

  // Kerusakan
  final sorted = pts.toList()..sort((a, b) => a.idx.compareTo(b.idx));
  final pointResults = <PointResult?>[];
  for (final p in sorted) {
    final type = types[p.typeCode];
    final r = guard(() => evaluatePoint(DamagePoint(location: p.location, typeCode: p.typeCode, severity: p.severity), types));
    pointResults.add(r);
    if (r != null && r.belowThreshold) warnings.add('belowThreshold:${p.idx}');
    if (isOddPair(p.location, p.typeCode)) warnings.add('oddPair:${p.idx}');
    if (type != null && type.requiresNote && (p.note == null || p.note!.trim().isEmpty)) warnings.add('noteRequired:${p.idx}');
    final nearThreshold = type?.threshold != null && (p.severity - type!.threshold!).abs() <= 5;
    if (nearThreshold && p.photoPath == null) warnings.add('photoNeeded:${p.idx}');
  }
  if (m.doubtful && m.photoPath == null) warnings.add('photoNeeded');
  final ik = pointResults.contains(null)
      ? null
      : pointResults.fold<double>(0, (a, r) => r!.ik > a ? r.ik : a);

  // Tajuk
  if (m.dieback == null) missing.add('dieback');
  final radii = [m.rN, m.rE, m.rS, m.rW];
  if (radii.contains(null)) missing.add('radii');
  CanopyLight? light;
  if (s.crownMethod == 'densiometer') {
    if (m.densioSpots == null) {
      missing.add('densioSpots');
    } else {
      light = guard(() => fromDensiometer(m.densioSpots!, grid25: m.densioGrid25));
    }
  } else {
    if (m.luxOutside == null || m.luxUnder == null) {
      missing.add('lux');
    } else {
      light = guard(() => fromLux(m.luxOutside!, m.luxUnder!));
      if (m.luxOutsideAt != null &&
          m.luxUnderAt != null &&
          luxGapTooLong(m.luxOutsideAt!, m.luxUnderAt!, max: Duration(seconds: s.luxGapSec))) {
        warnings.add('luxGap');
      }
    }
  }
  final lcr = (m.heightM == null || m.crownBaseM == null) ? null : guard(() => liveCrownRatio(m.heightM!, m.crownBaseM!));
  final cd = radii.contains(null) ? null : guard(() => crownDiameter(radii.cast<double>()));
  List<int>? classes;
  int? v;
  if (lcr != null && light != null && m.dieback != null && cd != null) {
    classes = [
      crownClass(CrownParam.liveCrownRatio, lcr),
      crownClass(CrownParam.density, light.density),
      crownClass(CrownParam.transparency, light.transparency),
      crownClass(CrownParam.dieback, m.dieback!),
      crownClass(CrownParam.diameter, cd),
    ];
    v = vcr(classes);
  }

  final hasError = warnings.any((w) => w.startsWith('error:'));
  final complete = missing.isEmpty && !hasError && point != null && lbds != null && ik != null && v != null;
  return TreeEval(
    result: complete ? TreeResult(status: status, point: point, lbdsM2: cm2ToM2(lbds), ik: ik, vcr: v) : null,
    missing: missing,
    warnings: warnings,
    point: point,
    diameterCm: diameter,
    lbdsCm2: lbds,
    ik: ik,
    lcr: lcr,
    transparency: light?.transparency,
    density: light?.density,
    crownDiameter: cd,
    crownClasses: classes,
    vcr: v,
    points: pointResults,
  );
}
