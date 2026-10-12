import 'package:flutter/material.dart';

import '../geofence_controller.dart';
import '../zone_draft.dart';

/// Bottom panel while a new zone is being placed: radius, Cancel / Save.
class ZoneDraftPanel extends StatelessWidget {
  const ZoneDraftPanel({
    super.key,
    required this.draft,
    required this.onRadiusChanged,
    required this.onCancel,
    required this.onSave,
    this.busy = false,
  });

  final ZoneDraft draft;
  final ValueChanged<double> onRadiusChanged;
  final VoidCallback onCancel;
  final VoidCallback onSave;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final radius = draft.radiusMeters;
    // Scrollable: at a large text scale the panel may not fit its slot.
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Новая зона. Нажмите на карту, чтобы переместить центр'),
          const SizedBox(height: 8),
          Text('Радиус: ${radius.round()} м'),
          Slider(
            value: radius,
            min: GeofenceController.minRadius,
            max: GeofenceController.maxRadius,
            divisions: 20,
            label: '${radius.round()} м',
            semanticFormatterCallback: (v) => 'Радиус ${v.round()} метров',
            onChanged: busy ? null : onRadiusChanged,
          ),
          // Stacks the buttons vertically when they don't fit in a row.
          OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            overflowAlignment: OverflowBarAlignment.end,
            children: [
              TextButton(onPressed: busy ? null : onCancel, child: const Text('Отмена')),
              FilledButton(onPressed: busy ? null : onSave, child: const Text('Сохранить…')),
            ],
          ),
        ],
      ),
    );
  }
}
