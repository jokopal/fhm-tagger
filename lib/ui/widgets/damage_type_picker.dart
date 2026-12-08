import 'package:material_ui/material_ui.dart';

import '../../core/damage.dart';
import '../../l10n/gen/app_localizations.dart';
import 'fields.dart';

String basisLabel(L l, SeverityBasis b) => switch (b) {
      SeverityBasis.circumference => l.bCircumference,
      SeverityBasis.roots => l.bRoots,
      SeverityBasis.crown => l.bCrown,
      SeverityBasis.branches => l.bBranches,
      SeverityBasis.foliage => l.bFoliage,
      SeverityBasis.free => l.bFree,
    };

String typeInfo(L l, DamageType t) =>
    [if (t.threshold != null) l.threshold(fmtNum(t.threshold)), basisLabel(l, t.basis)].join(' · ');

/// Lokasi kerusakan 1–9 (0 = tanpa kerusakan → 0 titik; ITTO Tabel 1).
String locationName(L l, int loc) => switch (loc) {
      1 => l.loc1,
      2 => l.loc2,
      3 => l.loc3,
      4 => l.loc4,
      5 => l.loc5,
      6 => l.loc6,
      7 => l.loc7,
      8 => l.loc8,
      9 => l.loc9,
      _ => '$loc',
    };

/// Dialog titik kerusakan baru. Hasil: (lokasi, kode, keparahan).
Future<(int, String, double)?> askDamagePoint(BuildContext context, Map<String, DamageType> types) =>
    showDialog(context: context, builder: (_) => _DamageDialog(types: types));

class _DamageDialog extends StatefulWidget {
  final Map<String, DamageType> types;
  const _DamageDialog({required this.types});
  @override
  State<_DamageDialog> createState() => _DamageDialogState();
}

class _DamageDialogState extends State<_DamageDialog> {
  int? _loc;
  String? _code;
  final _sev = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final codes = widget.types.keys.toList()..sort();
    final t = _code == null ? null : widget.types[_code];
    final sev = parseNum(_sev.text);
    final ok = _loc != null && _code != null && sev != null && !sev.isNaN && sev >= 0 && sev <= 100;
    return AlertDialog(
      title: Text(l.addDamage),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          DropdownButtonFormField<int>(
            initialValue: _loc,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.location),
            items: [for (var i = 1; i <= 9; i++) DropdownMenuItem(value: i, child: Text('$i ${locationName(L.of(context), i)}'))],
            onChanged: (v) => setState(() => _loc = v),
          ),
          DropdownButtonFormField<String>(
            initialValue: _code,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.damageType),
            items: [for (final c in codes) DropdownMenuItem(value: c, child: Text('$c ${widget.types[c]!.name}'))],
            onChanged: (v) => setState(() => _code = v),
          ),
          if (t != null) Padding(padding: const EdgeInsets.only(top: 4), child: Text(typeInfo(l, t))),
          TextField(
            controller: _sev,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.severity),
            onChanged: (_) => setState(() {}),
          ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: ok ? () => Navigator.pop(context, (_loc!, _code!, sev)) : null, child: Text(l.save)),
      ],
    );
  }
}
