import '../core/plot_scoring.dart';
import '../core/scoring.dart';
import 'report_data.dart';

/// Satu tabel laporan: judul, header, baris (nilai num/String/bool/null).
class ReportTable {
  final String name;
  final List<String> header;
  final List<List<Object?>> rows;
  const ReportTable(this.name, this.header, this.rows);
}

String healthName(HealthClass? c) => switch (c) {
      HealthClass.sangatRendah => 'Sangat rendah',
      HealthClass.rendah => 'Rendah',
      HealthClass.sedang => 'Sedang',
      HealthClass.tinggi => 'Tinggi',
      HealthClass.sangatTinggi => 'Sangat tinggi',
      null => '',
    };

String indicatorName(Indicator i) => switch (i) {
      Indicator.productivity => 'Produktivitas',
      Indicator.damage => 'Kerusakan',
      Indicator.crown => 'Tajuk',
    };

const statusName = {'alive': 'Hidup', 'dead': 'Mati', 'missing': 'Hilang'};

ReportTable tallysheet(ReportData d) => ReportTable('Tallysheet', [
      'Plot', 'PU', 'No', 'Jenis', 'Status', 'Penyebab mati', 'Jarak (m)', 'Azimut (°)',
      'Diameter (cm)', 'Titik ukur', 'LBDS (cm²)', 'Tinggi (m)', 'TBBC (m)',
      'Intensitas bawah (lux)', 'Intensitas luar (lux)', 'U (m)', 'T (m)', 'S (m)', 'B (m)', 'Dieback (%)',
      for (var i = 1; i <= 3; i++) ...['Lokasi $i', 'Tipe $i', 'Keparahan $i', 'Bobot lokasi $i', 'Bobot tipe $i', 'Bobot keparahan $i', 'IK $i'],
      'IK pohon', 'Nisbah tajuk hidup (%)', 'Transparansi (%)', 'Kerapatan (%)', 'Diameter tajuk (m)', 'Kelas tajuk', 'VCR',
      'Lengkap', 'Ragu', 'Catatan', 'Pengamat',
    ], [
      for (final t in d.trees)
        [
          t.plot, t.pu, t.tag, t.species, statusName[t.status] ?? t.status, t.deathCause, t.distanceM, t.azimuthDeg,
          t.diameterCm, t.point, t.lbdsCm2, t.heightM, t.crownBaseM,
          t.luxUnder, t.luxOutside, t.rN, t.rE, t.rS, t.rW, t.dieback,
          for (var i = 0; i < 3; i++)
            ...(i < t.points.length
                ? [t.points[i].location, t.points[i].typeCode, t.points[i].severity, t.points[i].wLocation, t.points[i].wType, t.points[i].wSeverity, t.points[i].ik]
                : List<Object?>.filled(7, null)),
          t.ik, t.lcr, t.transparency, t.density, t.crownDiameter, t.crownClasses?.join('-'), t.vcr,
          t.complete, t.doubtful, t.note, t.observer,
        ],
    ]);

ReportTable damagePoints(ReportData d) => ReportTable('titik_kerusakan',
    ['Plot', 'PU', 'No', 'Urutan', 'Lokasi', 'Tipe', 'Keparahan (%)', 'Bobot lokasi', 'Bobot tipe', 'Bobot keparahan', 'IK titik', 'Di bawah ambang'], [
  for (final t in d.trees)
    for (final (i, p) in t.points.indexed)
      [t.plot, t.pu, t.tag, i + 1, p.location, p.typeCode, p.severity, p.wLocation, p.wType, p.wSeverity, p.ik, p.belowThreshold],
]);

ReportTable puTable(ReportData d) => ReportTable('Rekap PU', [
      'Plot', 'PU', 'Pengamat', 'Lintang', 'Bujur', 'Akurasi GPS (m)', 'Lereng (°)', 'Jumlah pohon', 'Mati/hilang', 'Mortalitas (%)',
      'Penyebab kematian', 'LBDS DBH (m²)', 'LBDS DRC (m²)', 'IK', 'VCR', 'Skor DBH', 'Skor DRC', 'Skor produktivitas', 'Skor kerusakan',
      'Skor tajuk', 'Total', 'Kelas', 'Indikator terlemah', 'Total absolut', 'Kelas absolut',
    ], [
      for (final p in d.pus)
        [
          p.plot, p.pu, p.observer, p.lat, p.lon, p.accuracyM, p.slopeDeg, p.nTotal, p.nDead, p.mortalityPct,
          p.deathCauses.entries.map((e) => '${e.key}×${e.value}').join(' '),
          p.summary.lbdsDbh, p.summary.lbdsDrc, p.summary.ik, p.summary.vcr, p.rel.sDbh, p.rel.sDrc, p.rel.sProd, p.rel.sIk,
          p.rel.sVcr, p.rel.total, healthName(p.rel.cls), p.rel.weakest.map(indicatorName).join(', '), p.abs?.total, healthName(p.abs?.cls),
        ],
    ]);

ReportTable plotTable(ReportData d) => ReportTable('Skor plot', [
      'Plot', 'Status', 'Skor produktivitas', 'Skor kerusakan', 'Skor tajuk', 'Total', 'Kelas', 'Indikator terlemah', 'Total absolut', 'Kelas absolut',
    ], [
      for (final p in d.plots)
        [
          p.code, p.isFinal ? 'FINAL' : 'SEMENTARA', p.rel.plotProd, p.rel.plotIk, p.rel.plotVcr, p.rel.plotTotal, healthName(p.rel.plotClass),
          p.rel.plotWeakest.map(indicatorName).join(', '), p.abs?.plotTotal, healthName(p.abs?.plotClass),
        ],
    ]);

/// Rentang nilai untuk tiap skor 1–10 per indikator (tabel kelas yang dipakai).
ReportTable classTable(ReportData d) {
  final rows = <List<Object?>>[];
  void add(String plot, String ind, ClassTable? t) {
    if (t == null) return;
    final w = t.width;
    for (var s = 1; s <= 10; s++) {
      final lo = t.ascending ? t.min + (s - 1) * w : t.max - s * w;
      final hi = t.ascending ? t.min + s * w : t.max - (s - 1) * w;
      rows.add([plot, ind, t.ascending ? 'naik' : 'turun', s, lo, hi, t.min, t.max, w]);
    }
  }

  for (final p in d.plots) {
    final tb = p.rel.tables;
    add(p.code, 'LBDS DBH (m²)', tb.dbh);
    add(p.code, 'LBDS DRC (m²)', tb.drc);
    add(p.code, 'IK', tb.ik);
    add(p.code, 'VCR', tb.vcr);
  }
  return ReportTable('Kelas skor', ['Plot', 'Indikator', 'Arah', 'Skor', 'Batas bawah', 'Batas atas', 'Min', 'Maks', 'Lebar kelas'], rows);
}

ReportTable trendTable(ReportData d) => ReportTable('Tren', ['Plot', 'PU', 'Periode', 'Total relatif', 'Total absolut', 'Mortalitas (%)'], [
      for (final t in d.trend) [t.plot, t.pu ?? '(plot)', t.period, t.relTotal, t.absTotal, t.mortalityPct],
    ]);

ReportTable metaTable(ReportData d) => ReportTable('Metadata', ['Kunci', 'Nilai'], [
      ['Proyek', d.projectName],
      ['Periode', d.periodName],
      for (final (k, v) in d.meta.entries) [k, v],
    ]);
