import 'package:flutter/material.dart';

import '../../domain/geofence_zone.dart';

enum _ZoneAction { rename, delete }

/// Plain zone list. Without [onRename] and [onDelete] there is no actions
/// menu, so it also works as a zone picker.
class ZoneListView extends StatelessWidget {
  const ZoneListView({
    super.key,
    required this.zones,
    this.selectedZoneId,
    this.unregisteredZoneIds = const {},
    this.enabled = true,
    this.onTap,
    this.onRename,
    this.onDelete,
  });

  final List<GeofenceZone> zones;
  final String? selectedZoneId;

  /// Zones not tracked by the OS: shown with a warning icon and text.
  final Set<String> unregisteredZoneIds;

  /// `false` disables the actions menu (e.g. while busy).
  final bool enabled;
  final ValueChanged<GeofenceZone>? onTap;
  final ValueChanged<GeofenceZone>? onRename;
  final ValueChanged<GeofenceZone>? onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemCount: zones.length, itemBuilder: (context, index) => _buildTile(zones[index]));
  }

  Widget _buildTile(GeofenceZone zone) {
    final unregistered = unregisteredZoneIds.contains(zone.id);
    final hasActions = onRename != null || onDelete != null;
    return ListTile(
      key: ValueKey('zone-tile-${zone.id}'),
      selected: zone.id == selectedZoneId,
      leading: Icon(unregistered ? Icons.warning_amber : Icons.place, color: unregistered ? Colors.orange : null),
      title: Text(zone.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        unregistered ? 'Не отслеживается — повторим при следующем запуске' : 'Радиус ${zone.radiusMeters.round()} м',
      ),
      onTap: onTap == null ? null : () => onTap!(zone),
      trailing: hasActions ? _buildMenu(zone) : null,
    );
  }

  Widget _buildMenu(GeofenceZone zone) {
    return PopupMenuButton<_ZoneAction>(
      tooltip: 'Действия с зоной «${zone.name}»',
      enabled: enabled,
      onSelected: (action) => switch (action) {
        _ZoneAction.rename => onRename?.call(zone),
        _ZoneAction.delete => onDelete?.call(zone),
      },
      itemBuilder: (context) => [
        if (onRename != null) const PopupMenuItem(value: _ZoneAction.rename, child: Text('Переименовать')),
        if (onDelete != null) const PopupMenuItem(value: _ZoneAction.delete, child: Text('Удалить')),
      ],
    );
  }
}
