import 'package:flutter/material.dart';

import '../../domain/geofence_zone.dart';
import 'zone_list_view.dart';

/// Shown in the panel and in the SnackBar on a map tap at the limit.
String zoneLimitText(int maxZones) => 'Достигнут лимит: $maxZones зон. Удалите зону, чтобы добавить новую.';

/// «Зоны» tab: counter, «Добавить», limit hint, empty state and the list.
class ZonesPanel extends StatelessWidget {
  const ZonesPanel({
    super.key,
    required this.zones,
    required this.maxZones,
    required this.canAdd,
    required this.onAdd,
    this.selectedZoneId,
    this.unregisteredZoneIds = const {},
    this.enabled = true,
    this.onTap,
    this.onRename,
    this.onDelete,
  });

  final List<GeofenceZone> zones;
  final int maxZones;
  final bool canAdd;
  final VoidCallback onAdd;
  final String? selectedZoneId;
  final Set<String> unregisteredZoneIds;
  final bool enabled;
  final ValueChanged<GeofenceZone>? onTap;
  final ValueChanged<GeofenceZone>? onRename;
  final ValueChanged<GeofenceZone>? onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Row(
            children: [
              Expanded(child: Text('Зоны: ${zones.length} из $maxZones', style: textTheme.titleMedium)),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                onPressed: canAdd ? onAdd : null,
                icon: const Icon(Icons.add),
                label: const Text('Добавить'),
              ),
            ],
          ),
        ),
        // Flexible + scroll: on a short panel with large text the hint must
        // not push the list out of bounds.
        if (zones.length >= maxZones)
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Text(zoneLimitText(maxZones), style: textTheme.bodySmall),
            ),
          ),
        Expanded(
          flex: 2,
          child: zones.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Зон пока нет. Нажмите на карту или «Добавить», '
                      'чтобы создать зону.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ZoneListView(
                  zones: zones,
                  selectedZoneId: selectedZoneId,
                  unregisteredZoneIds: unregisteredZoneIds,
                  enabled: enabled,
                  onTap: onTap,
                  onRename: onRename,
                  onDelete: onDelete,
                ),
        ),
      ],
    );
  }
}
