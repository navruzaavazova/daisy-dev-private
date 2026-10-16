import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../domain/geofence_route.dart';
import '../domain/geofence_zone.dart';
import 'event_log_controller.dart';
import 'geofence_controller.dart';
import 'route_controller.dart';
import 'widgets/confirm_dialog.dart';
import 'widgets/error_bar.dart';
import 'widgets/event_log_view.dart';
import 'widgets/geofence_zones_map.dart';
import 'widgets/permission_banner.dart';
import 'widgets/route_create_dialog.dart';
import 'widgets/routes_panel.dart';
import 'widgets/zone_draft_panel.dart';
import 'widgets/zone_name_dialog.dart';
import 'widgets/zones_panel.dart';
import 'zone_draft.dart';

enum _MenuAction { deleteAll }

class GeofenceScreen extends StatefulWidget {
  const GeofenceScreen({
    super.key,
    this.createZonesController,
    this.createLogController,
    this.createRouteController,
    this.showMapTiles = true,
  });

  /// Factories for tests; the screen owns and disposes what they create.
  /// `null` builds the default controller.
  final GeofenceController Function()? createZonesController;
  final EventLogController Function()? createLogController;
  final RouteController Function(GeofenceController zones, EventLogController log)? createRouteController;

  /// `false` in tests: no tile layer, no network.
  final bool showMapTiles;

  @override
  State<GeofenceScreen> createState() => _GeofenceScreenState();
}

class _GeofenceScreenState extends State<GeofenceScreen> with WidgetsBindingObserver {
  static const _focusZoom = 16.0;
  static const _fitPadding = 48.0;

  late final _zones = widget.createZonesController?.call() ?? GeofenceController();
  late final _log = widget.createLogController?.call() ?? EventLogController();

  /// Reads zones and the log from the controllers above, recomputes
  /// suggestions when they change.
  late final _routes =
      widget.createRouteController?.call(_zones, _log) ??
      RouteController(
        zones: () => _zones.zones,
        logEntries: () => _log.entries,
        inputs: Listenable.merge([_zones, _log]),
      );
  final _mapController = MapController();
  bool _mapReady = false;

  /// Initial centering is done or no longer wanted (the user moved the map
  /// or saved a zone): the camera must not jump after that.
  bool _centered = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _zones.addListener(_centerOnFirstData);
    unawaited(_zones.init());
    unawaited(_log.init());
    unawaited(_routes.init());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Events may have arrived while we were in background, and the user may
    // have changed permissions in system settings.
    _zones.onResumed();
    _log.reload();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Before the controllers it listens to.
    _routes.dispose();
    _zones
      ..removeListener(_centerOnFirstData)
      ..dispose();
    _log.dispose();
    _mapController.dispose();
    super.dispose();
  }

  void _onMapReady() {
    _mapReady = true;
    _centerOnFirstData();
  }

  void _onUserGesture() => _centered = true;

  /// Once, when both the map and the zones are ready: fit all zones, or go to
  /// the user's location if there are none (waits for the fix unless the user
  /// has touched the map by then).
  void _centerOnFirstData() {
    if (_centered || !_mapReady || !_zones.initialized) return;
    final centers = {for (final z in _zones.zones) z.center}.toList();
    if (centers.isEmpty) {
      if (_zones.myLocation case final location?) {
        _centered = true;
        _mapController.move(location, _focusZoom);
      }
      return;
    }
    _centered = true;
    // One point (or a map too small for the padding) makes a degenerate fit.
    final size = _mapController.camera.nonRotatedSize;
    if (centers.length == 1 || size.shortestSide <= 2 * _fitPadding) {
      _mapController.move(centers.first, _focusZoom);
      return;
    }
    _mapController.fitCamera(
      CameraFit.coordinates(coordinates: centers, padding: const EdgeInsets.all(_fitPadding), maxZoom: _focusZoom),
    );
  }

  void _showSnackBar(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _onMapTap(LatLng point) {
    if (!_zones.startDraft(point) && _zones.limitReached) {
      _showSnackBar(zoneLimitText(GeofenceController.maxZones));
    }
  }

  /// Accessible alternative to a map tap: draft at the visible center.
  void _onAddPressed() => _zones.startDraft(_mapController.camera.center);

  Future<void> _onSaveDraft() async {
    final name = await showZoneNameDialog(
      context,
      title: 'Новая зона',
      submitLabel: 'Сохранить',
      initialName: _zones.suggestZoneName(),
      validate: (n) => _zones.validateZoneName(n),
      onSubmit: _zones.saveDraft,
    );
    if (!mounted || name == null) return;
    _centered = true;
    _focusZone(_zones.selectedZone);
  }

  Future<void> _onRename(GeofenceZone zone) => showZoneNameDialog(
    context,
    title: 'Переименовать зону',
    submitLabel: 'Переименовать',
    initialName: zone.name,
    validate: (n) => _zones.validateZoneName(n, exceptZoneId: zone.id),
    onSubmit: (n) => _zones.renameZone(zone.id, n),
  );

  Future<void> _onDelete(GeofenceZone zone) async {
    final routeCount = _routes.routesForZone(zone.id);
    final confirmed = await showConfirmDialog(
      context,
      title: 'Удалить зону «${zone.name}»?',
      message: [
        'Отслеживание этой зоны прекратится. Записи журнала сохранятся.',
        if (routeCount > 0) 'Маршруты с этой зоной ($routeCount) тоже будут удалены.',
      ].join(' '),
      confirmLabel: 'Удалить',
    );
    if (!mounted || !confirmed) return;
    await _zones.deleteZone(zone.id);
  }

  Future<void> _onDeleteAll() async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Удалить все зоны (${_zones.zones.length})?',
      message: [
        'Отслеживание всех зон прекратится. Записи журнала сохранятся.',
        if (_routes.routes.isNotEmpty) 'Все маршруты тоже будут удалены.',
      ].join(' '),
      confirmLabel: 'Удалить',
    );
    if (!mounted || !confirmed) return;
    await _zones.deleteAllZones();
  }

  Future<void> _onAddRoute() => showRouteCreateDialog(
    context,
    zones: _zones.zones,
    validate: _routes.validateNewRoute,
    validateName: _routes.validateRouteName,
    autoName: _routes.autoName,
    onSubmit: (from, to, name) => _routes.addRoute(fromZoneId: from, toZoneId: to, name: name),
  );

  Future<void> _onRenameRoute(GeofenceRoute route) => showZoneNameDialog(
    context,
    title: 'Переименовать маршрут',
    submitLabel: 'Переименовать',
    initialName: route.name ?? '',
    helperText: 'Оставьте пустым — название по зонам',
    validate: _routes.validateRouteName,
    onSubmit: (n) => _routes.renameRoute(route.id, n),
  );

  Future<void> _onDeleteRoute(GeofenceRoute route) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Удалить маршрут «${_routes.routeName(route)}»?',
      message: 'Записи журнала сохранятся.',
      confirmLabel: 'Удалить',
    );
    if (!mounted || !confirmed) return;
    await _routes.deleteRoute(route.id);
  }

  void _dismissErrors() {
    _routes.dismissError();
    _zones.dismissError();
  }

  void _onZoneTap(GeofenceZone zone) {
    _zones.selectZone(zone.id);
    if (_zones.selectedZoneId == zone.id) _focusZone(zone);
  }

  void _focusZone(GeofenceZone? zone) {
    if (zone != null) _mapController.move(zone.center, _focusZoom);
  }

  Future<void> _onMyLocationPressed() async {
    if (_zones.permissionsState?.foregroundLocation != true) {
      _showSnackBar('Нет доступа к геолокации');
      return;
    }
    await _zones.refreshMyLocation();
    if (!mounted) return;
    if (_zones.myLocation case final location?) {
      _mapController.move(location, _focusZoom);
    } else {
      _showSnackBar('Не удалось определить местоположение');
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: ListenableBuilder(
        listenable: _zones,
        builder: (context, _) {
          final c = _zones;
          return Scaffold(
            appBar: AppBar(
              title: const Text('Geofence Demo'),
              actions: [
                IconButton(
                  tooltip: 'Моё местоположение',
                  icon: const Icon(Icons.my_location),
                  onPressed: _onMyLocationPressed,
                ),
                PopupMenuButton<_MenuAction>(
                  tooltip: 'Ещё',
                  onSelected: (_) => _onDeleteAll(),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: _MenuAction.deleteAll,
                      enabled: c.canDeleteAll,
                      child: const Text('Удалить все зоны'),
                    ),
                  ],
                ),
              ],
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (c.permissionsState case final p? when !p.readyForBackground)
                  PermissionBanner(state: p, onRequest: c.requestPermissions, onOpenSettings: c.openSettings),
                // Own builder: route errors don't rebuild the map.
                ListenableBuilder(
                  listenable: _routes,
                  builder: (context, _) => switch (_routes.error ?? c.error) {
                    final error? => ErrorBar(message: error, onDismiss: _dismissErrors),
                    null => const SizedBox.shrink(),
                  },
                ),
                Expanded(
                  flex: 3,
                  child: ListenableBuilder(
                    listenable: _routes,
                    builder: (context, _) => GeofenceZonesMap(
                      mapController: _mapController,
                      zones: c.zones,
                      selectedZoneId: c.selectedZoneId,
                      unregisteredZoneIds: c.unregisteredZoneIds,
                      draft: c.draft,
                      myLocation: c.myLocation,
                      routeLines: _routes.routeLines,
                      showTiles: widget.showMapTiles,
                      onMapTap: _onMapTap,
                      // With a draft, marker taps fall through to the map and
                      // move the draft.
                      onZoneTap: c.draft == null ? _onZoneTap : null,
                      onMapReady: _onMapReady,
                      onUserGesture: _onUserGesture,
                    ),
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  flex: 2,
                  child: switch (c.draft) {
                    final draft? => ZoneDraftPanel(
                      draft: draft,
                      busy: c.busy,
                      onRadiusChanged: c.setDraftRadius,
                      onCancel: c.cancelDraft,
                      onSave: _onSaveDraft,
                    ),
                    null => _buildTabs(c),
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabs(GeofenceController c) {
    return Column(
      children: [
        // Scrollable: three tabs with a badge don't fit 320 dp at large text.
        TabBar(
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: [
            Tab(text: 'Зоны ${c.zones.length}/${GeofenceController.maxZones}'),
            Tab(
              child: ListenableBuilder(
                listenable: _routes,
                builder: (context, _) {
                  final count = _routes.suggestions.length;
                  return Badge(isLabelVisible: count > 0, label: Text('$count'), child: const Text('Маршруты'));
                },
              ),
            ),
            const Tab(text: 'Журнал'),
          ],
        ),
        Expanded(
          child: TabBarView(
            children: [
              ZonesPanel(
                zones: c.zones,
                maxZones: GeofenceController.maxZones,
                canAdd: c.canAddZone,
                onAdd: _onAddPressed,
                selectedZoneId: c.selectedZoneId,
                unregisteredZoneIds: c.unregisteredZoneIds,
                enabled: !c.busy,
                onTap: _onZoneTap,
                onRename: _onRename,
                onDelete: _onDelete,
              ),
              ListenableBuilder(listenable: _routes, builder: (context, _) => _buildRoutes(c)),
              // Own builder: live log updates don't rebuild the zone UI.
              ListenableBuilder(listenable: _log, builder: (context, _) => _buildLog(context)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRoutes(GeofenceController zones) {
    final r = _routes;
    return RoutesPanel(
      routes: r.routes,
      suggestions: r.suggestions,
      routeName: r.routeName,
      routeSubtitle: r.customNameSubtitle,
      suggestionTitle: r.suggestionTitle,
      maxRoutes: RouteController.maxRoutes,
      canAdd: r.canAddRoute,
      onAdd: _onAddRoute,
      zoneCount: zones.zones.length,
      enabled: !r.busy,
      onRename: _onRenameRoute,
      onDelete: _onDeleteRoute,
      onAcceptSuggestion: r.acceptSuggestion,
      onDismissSuggestion: r.dismissSuggestion,
    );
  }

  Widget _buildLog(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 4, 0),
          child: Row(
            children: [
              Expanded(child: Text('Журнал', style: Theme.of(context).textTheme.titleMedium)),
              TextButton(
                onPressed: _log.entries.isEmpty && _log.completions.isEmpty ? null : _log.clear,
                child: const Text('Очистить'),
              ),
            ],
          ),
        ),
        Expanded(
          child: EventLogView(entries: _log.entries, completions: _log.completions),
        ),
      ],
    );
  }
}
