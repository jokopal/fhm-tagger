import 'package:material_ui/material_ui.dart';

import '../../core/height.dart';
import '../../l10n/gen/app_localizations.dart';
import '../clinometer_page.dart';
import '../widgets/fields.dart';

/// Kalkulator tinggi klinometer. Hasil: (tinggi m, metode).
Future<(double, String)?> showHeightCalc(BuildContext context) =>
    Navigator.push<(double, String)>(context, MaterialPageRoute(fullscreenDialog: true, builder: (_) => const HeightCalcPage()));

class HeightCalcPage extends StatefulWidget {
  const HeightCalcPage({super.key});
  @override
  State<HeightCalcPage> createState() => _HeightCalcPageState();
}

class _HeightCalcPageState extends State<HeightCalcPage> {
  final _slopeDist = TextEditingController(), _slope = TextEditingController(), _d = TextEditingController();
  final _top = TextEditingController(), _bottom = TextEditingController();
  AngleUnit _unit = AngleUnit.degree;
  bool _depression = true;
  String _method = 'klinometer manual';

  double? get _dist {
    final sd = parseNum(_slopeDist.text), sl = parseNum(_slope.text);
    if (sd != null && !sd.isNaN && sl != null && !sl.isNaN) {
      try {
        return horizontalDistance(sd, sl);
      } on ArgumentError {
        return null;
      }
    }
    final d = parseNum(_d.text);
    return (d == null || d.isNaN) ? null : d;
  }

  (double?, String?) get _height {
    final d = _dist, a = parseNum(_top.text), b = parseNum(_bottom.text);
    if (d == null || a == null || b == null || a.isNaN || b.isNaN) return (null, null);
    try {
      return (treeHeight(distanceM: d, top: a, bottom: b, bottomIsDepression: _depression, unit: _unit), null);
    } on ArgumentError catch (e) {
      return (null, '${e.message}');
    }
  }

  Future<void> _phone() async {
    final r = await Navigator.push<ClinoReadingResult>(context, MaterialPageRoute(builder: (_) => const ClinometerPage()));
    if (r == null) return;
    setState(() {
      _unit = AngleUnit.degree;
      _top.text = fmtNum(r.topDeg, 1);
      _bottom.text = fmtNum(r.bottomDeg, 1);
      _depression = r.bottomIsDepression;
      _method = 'klinometer HP';
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final (h, err) = _height;
    final d = _dist;
    void ch(String _) => setState(() {});
    Widget f(TextEditingController c, String label) => TextField(
          controller: c,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          decoration: InputDecoration(labelText: label, isDense: true),
          onChanged: ch,
        );
    return Scaffold(
      appBar: AppBar(title: Text(l.clinoTitle)),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(
              child: err != null
                  ? Text(err, style: TextStyle(color: Theme.of(context).colorScheme.error))
                  : Text(h == null ? 'H = –' : 'H = ${h.toStringAsFixed(2).replaceAll('.', ',')} m',
                      style: Theme.of(context).textTheme.titleLarge),
            ),
            FilledButton(onPressed: h == null ? null : () => Navigator.pop(context, (h, _method)), child: Text(l.use)),
          ]),
        ),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [
          Expanded(child: f(_slopeDist, l.slopeDist)),
          const SizedBox(width: 12),
          Expanded(child: f(_slope, l.slopeDeg)),
        ]),
        f(_d, l.horizDist),
        if (d != null) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text('D = ${fmtNum(d)} m')),
        const SizedBox(height: 12),
        SegmentedButton<AngleUnit>(
          segments: const [ButtonSegment(value: AngleUnit.degree, label: Text('°')), ButtonSegment(value: AngleUnit.percent, label: Text('%'))],
          selected: {_unit},
          onSelectionChanged: (v) => setState(() => _unit = v.first),
        ),
        f(_top, l.angleTop),
        f(_bottom, l.angleBottom),
        CheckboxListTile(value: _depression, title: Text(l.depression), onChanged: (v) => setState(() => _depression = v ?? true)),
        OutlinedButton.icon(onPressed: _phone, icon: const Icon(Icons.phone_android), label: Text(l.usePhone)),
      ]),
    );
  }
}
