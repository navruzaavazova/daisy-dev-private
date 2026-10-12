import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/geofence_route.dart';
import '../../domain/geofence_zone.dart';

/// `true` if a route was created, `false` on cancel.
Future<bool> showRouteCreateDialog(
  BuildContext context, {
  required List<GeofenceZone> zones,
  required String? Function(String? fromId, String? toId) validate,
  required String? Function(String name) validateName,
  required String Function(String fromId, String toId) autoName,
  required Future<String?> Function(String fromId, String toId, String? name) onSubmit,
}) async {
  final created = await showDialog<bool>(
    context: context,
    builder: (_) => RouteCreateDialog(
      zones: zones,
      validate: validate,
      validateName: validateName,
      autoName: autoName,
      onSubmit: onSubmit,
    ),
  );
  return created ?? false;
}

/// «Откуда» / «Куда» / optional name with inline errors: local checks first,
/// then [onSubmit] (the repository). Stays open on error.
class RouteCreateDialog extends StatefulWidget {
  const RouteCreateDialog({
    super.key,
    required this.zones,
    required this.validate,
    required this.validateName,
    required this.autoName,
    required this.onSubmit,
  });

  final List<GeofenceZone> zones;

  /// Error text for the pair or `null`.
  final String? Function(String? fromId, String? toId) validate;

  /// Error text for the name or `null`.
  final String? Function(String name) validateName;

  /// Hint of the name field: the name used when it's left empty.
  final String Function(String fromId, String toId) autoName;

  /// `null` means success and closes the dialog; otherwise an error text.
  /// A blank name is passed as `null`.
  final Future<String?> Function(String fromId, String toId, String? name) onSubmit;

  @override
  State<RouteCreateDialog> createState() => _RouteCreateDialogState();
}

class _RouteCreateDialogState extends State<RouteCreateDialog> {
  final _name = TextEditingController();
  String? _fromId;
  String? _toId;

  /// Pair or submit error, under the fields.
  String? _error;
  String? _nameError;
  bool _submitting = false;

  bool get _canSubmit => !_submitting && _fromId != null && _toId != null;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _onFromChanged(String? id) => setState(() {
    _fromId = id;
    _error = widget.validate(_fromId, _toId);
  });

  void _onToChanged(String? id) => setState(() {
    _toId = id;
    _error = widget.validate(_fromId, _toId);
  });

  void _onNameChanged(String value) {
    setState(() => _nameError = widget.validateName(value));
  }

  Future<void> _submit() async {
    final from = _fromId;
    final to = _toId;
    if (!_canSubmit || from == null || to == null) return;
    final error = widget.validate(from, to);
    final nameError = widget.validateName(_name.text);
    if (error != null || nameError != null) {
      setState(() {
        _error = error;
        _nameError = nameError;
      });
      return;
    }
    final trimmed = _name.text.trim();
    setState(() {
      _submitting = true;
      _error = null;
    });
    final result = await widget.onSubmit(from, to, trimmed.isEmpty ? null : trimmed);
    if (!mounted) return;
    if (result == null) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _submitting = false;
      _error = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final from = _fromId;
    final to = _toId;
    final error = _error;
    return PopScope(
      canPop: !_submitting,
      child: AlertDialog(
        title: const Text('Новый маршрут'),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _zoneField(key: const ValueKey('route-from'), label: 'Откуда', value: from, onChanged: _onFromChanged),
            const SizedBox(height: 12),
            _zoneField(key: const ValueKey('route-to'), label: 'Куда', value: to, onChanged: _onToChanged),
            const SizedBox(height: 12),
            TextField(
              controller: _name,
              enabled: !_submitting,
              maxLength: RouteRules.maxNameLength,
              // The counter turns red; the error text is ours.
              maxLengthEnforcement: MaxLengthEnforcement.none,
              textInputAction: TextInputAction.done,
              onChanged: _onNameChanged,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: 'Название (необязательно)',
                hintText: from != null && to != null ? widget.autoName(from, to) : null,
                errorText: _nameError,
                errorMaxLines: 3,
              ),
            ),
            if (error != null)
              Semantics(
                liveRegion: true,
                child: Text(error, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: _submitting ? null : () => Navigator.of(context).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: _canSubmit ? _submit : null,
            child: _submitting
                ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Создать'),
          ),
        ],
      ),
    );
  }

  Widget _zoneField({
    required Key key,
    required String label,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      key: key,
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final zone in widget.zones)
          DropdownMenuItem(
            value: zone.id,
            child: Text(zone.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: _submitting ? null : onChanged,
    );
  }
}
