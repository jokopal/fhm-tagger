import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../l10n/gen/app_localizations.dart';

/// Angka dengan koma/titik desimal; '' → null; tak valid → NaN.
double? parseNum(String s) {
  final t = s.trim().replaceAll(',', '.');
  if (t.isEmpty) return null;
  return double.tryParse(t) ?? double.nan;
}

String fmtNum(double? v, [int digits = 2]) {
  if (v == null) return '';
  final s = v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(digits);
  return s.replaceAll('.', ',');
}

void showError(BuildContext c, Object e) {
  final msg = e is StateError ? e.message : (e is ArgumentError ? '${e.message}' : '$e');
  ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(msg)));
}

/// Kolom isian yang langsung tersimpan (autosave per kolom, PRD §7).
class AutoField extends StatefulWidget {
  final String table, rowId, column, label;
  final Object? initial;
  final bool numeric, integer;
  final String? suffix;
  final bool enabled;

  /// Kolom wajib (NOT NULL): isian kosong tidak disimpan, nilai lama dipertahankan.
  final bool required;

  /// Nilai yang disimpan saat isian teks dikosongkan (bawaan null).
  final Object? emptyValue;
  final ValueChanged<Object?>? onSaved;
  const AutoField({
    super.key,
    required this.table,
    required this.rowId,
    required this.column,
    required this.label,
    this.initial,
    this.numeric = true,
    this.integer = false,
    this.suffix,
    this.enabled = true,
    this.required = false,
    this.emptyValue,
    this.onSaved,
  });

  @override
  State<AutoField> createState() => _AutoFieldState();
}

class _AutoFieldState extends State<AutoField> {
  late final _c = TextEditingController(
      text: widget.initial is double ? fmtNum(widget.initial as double, 4) : (widget.initial?.toString() ?? ''));
  String? _err;
  final _focus = FocusNode();

  @override
  void didUpdateWidget(AutoField old) {
    super.didUpdateWidget(old);
    if (!_focus.hasFocus && widget.initial != old.initial) {
      final v = widget.initial;
      final cur = widget.numeric ? parseNum(_c.text) : _c.text;
      if (cur != v) _c.text = v is double ? fmtNum(v, 4) : (v?.toString() ?? '');
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _save(String s) async {
    Object? v;
    if (widget.numeric) {
      final n = parseNum(s);
      if (n != null && n.isNaN) {
        setState(() => _err = L.of(context).invalidNumber);
        return;
      }
      if (widget.integer && n != null && n != n.roundToDouble()) {
        setState(() => _err = L.of(context).intRequired);
        return;
      }
      v = (widget.integer && n != null) ? n.toInt() : n;
    } else {
      v = s.trim().isEmpty ? widget.emptyValue : s.trim();
    }
    setState(() => _err = null);
    if (v == null && widget.required) return;
    try {
      await AppScope.of(context).repo.setField(widget.table, widget.rowId, widget.column, v);
      widget.onSaved?.call(v);
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) => TextField(
        controller: _c,
        focusNode: _focus,
        enabled: widget.enabled,
        keyboardType: widget.numeric ? const TextInputType.numberWithOptions(decimal: true, signed: true) : TextInputType.text,
        decoration: InputDecoration(labelText: widget.label, suffixText: widget.suffix, errorText: _err, isDense: true),
        onChanged: _save,
      );
}
