import 'package:flutter/material.dart';

import '../../domain/geofence_route.dart';
import '../../domain/route_suggestions.dart';
import 'route_suggestion_card.dart';

enum _RouteAction { rename, delete }

/// «Маршруты» tab: counter, «Добавить», suggestions, empty state and the
/// list. Everything is in one ListView so a short panel never overflows.
class RoutesPanel extends StatelessWidget {
  const RoutesPanel({
    super.key,
    required this.routes,
    required this.suggestions,
    required this.routeName,
    this.routeSubtitle,
    required this.suggestionTitle,
    required this.maxRoutes,
    required this.canAdd,
    required this.onAdd,
    this.zoneCount = 0,
    this.enabled = true,
    this.onRename,
    this.onDelete,
    this.onAcceptSuggestion,
    this.onDismissSuggestion,
  });

  final List<GeofenceRoute> routes;
  final List<RouteSuggestion> suggestions;
  final String Function(GeofenceRoute route) routeName;

  /// Second line of a route, e.g. the zones under a custom name.
  final String? Function(GeofenceRoute route)? routeSubtitle;
  final String Function(RouteSuggestion suggestion) suggestionTitle;
  final int maxRoutes;
  final bool canAdd;
  final VoidCallback onAdd;

  /// Fewer than two zones shows «Нужно минимум две зоны».
  final int zoneCount;

  /// `false` disables the actions menu and «Создать» (e.g. while busy).
  final bool enabled;
  final ValueChanged<GeofenceRoute>? onRename;
  final ValueChanged<GeofenceRoute>? onDelete;
  final ValueChanged<RouteSuggestion>? onAcceptSuggestion;
  final ValueChanged<RouteSuggestion>? onDismissSuggestion;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: Row(
            children: [
              Expanded(child: Text('Маршруты: ${routes.length} из $maxRoutes', style: textTheme.titleMedium)),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                onPressed: canAdd ? onAdd : null,
                icon: const Icon(Icons.add),
                label: const Text('Добавить'),
              ),
            ],
          ),
        ),
        if (zoneCount < 2)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Text('Нужно минимум две зоны', style: textTheme.bodySmall),
          ),
        for (final s in suggestions)
          RouteSuggestionCard(
            key: ValueKey('route-suggestion-${s.fromZoneId}-${s.toZoneId}'),
            title: suggestionTitle(s),
            suggestion: s,
            enabled: enabled,
            onAccept: () => onAcceptSuggestion?.call(s),
            onDismiss: () => onDismissSuggestion?.call(s),
          ),
        // With fewer than two zones the call to action can't be followed.
        if (routes.isEmpty && zoneCount >= 2)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Маршрутов пока нет. Создайте маршрут между двумя зонами '
              'или дождитесь подсказки.',
              textAlign: TextAlign.center,
            ),
          ),
        for (final route in routes) _buildTile(route),
      ],
    );
  }

  Widget _buildTile(GeofenceRoute route) {
    final name = routeName(route);
    final subtitle = routeSubtitle?.call(route);
    final hasActions = onRename != null || onDelete != null;
    return ListTile(
      key: ValueKey('route-tile-${route.id}'),
      leading: const Icon(Icons.route),
      title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: subtitle == null ? null : Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: hasActions ? _buildMenu(route, name) : null,
    );
  }

  Widget _buildMenu(GeofenceRoute route, String name) {
    return PopupMenuButton<_RouteAction>(
      tooltip: 'Действия с маршрутом «$name»',
      enabled: enabled,
      onSelected: (action) => switch (action) {
        _RouteAction.rename => onRename?.call(route),
        _RouteAction.delete => onDelete?.call(route),
      },
      itemBuilder: (context) => [
        if (onRename != null) const PopupMenuItem(value: _RouteAction.rename, child: Text('Переименовать')),
        if (onDelete != null) const PopupMenuItem(value: _RouteAction.delete, child: Text('Удалить')),
      ],
    );
  }
}
