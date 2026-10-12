import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/geofence_zone.dart';

/// Trimmed name, or `null` if cancelled.
Future<String?> showZoneNameDialog(
  BuildContext context, {
  required String title,
  required String submitLabel,
  String initialName = '',
  String? helperText,
  required String? Function(String name) validate,
  required Future<String?> Function(String name) onSubmit,
}) => showDialog<String>(
  context: context,
  builder: (_) => ZoneNameDialog(
    title: title,
    submitLabel: submitLabel,
    initialName: initialName,
    helperText: helperText,
    validate: validate,
    onSubmit: onSubmit,
  ),
);

/// Name input with inline errors: local [validate] first, then [onSubmit]
/// (the repository). Stays open on error.
class ZoneNameDialog extends StatefulWidget {
  const ZoneNameDialog({
    super.key,
    required this.title,
    required this.submitLabel,
    this.initialName = '',
    this.helperText,
    required this.validate,
    required this.onSubmit,
  });

  final String title;
  final String submitLabel;
  final String initialName;

  /// Hint under the field, e.g. what an empty name means.
  final String? helperText;

  /// Error text or `null`.
  final String? Function(String name) validate;

  /// `null` means success and closes the dialog; otherwise an error text.
  final Future<String?> Function(String name) onSubmit;

  @override
  State<ZoneNameDialog> createState() => _ZoneNameDialogState();
}

class _ZoneNameDialogState extends State<ZoneNameDialog> {
  late final _text = TextEditingController(text: widget.initialName)
    ..selection = TextSelection(baseOffset: 0, extentOffset: widget.initialName.length);

  /// Shown only after the first edit or submit.
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() => _error = widget.validate(value));
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final name = _text.text.trim();
    final error = widget.validate(name);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    final result = await widget.onSubmit(name);
    if (!mounted) return;
    if (result == null) {
      Navigator.of(context).pop(name);
      return;
    }
    setState(() {
      _submitting = false;
      _error = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_submitting,
      child: AlertDialog(
        title: Text(widget.title),
        content: TextField(
          controller: _text,
          autofocus: true,
          enabled: !_submitting,
          maxLength: GeofenceZone.maxNameLength,
          // The counter turns red; the error text is ours.
          maxLengthEnforcement: MaxLengthEnforcement.none,
          textInputAction: TextInputAction.done,
          onChanged: _onChanged,
          onSubmitted: (_) => _submit(),
          decoration: InputDecoration(
            labelText: 'Название',
            helperText: widget.helperText,
            helperMaxLines: 3,
            errorText: _error,
            errorMaxLines: 3,
          ),
        ),
        actions: [
          TextButton(onPressed: _submitting ? null : () => Navigator.of(context).pop(), child: const Text('Отмена')),
          FilledButton(
            onPressed: _submitting ? null : _submit,
            child: _submitting
                ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(widget.submitLabel),
          ),
        ],
      ),
    );
  }
}
