import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

import '../data/route_repository.dart';
import '../domain/geofence_log_entry.dart';
import '../domain/geofence_route.dart';
import '../domain/geofence_route_exception.dart';
import '../domain/geofence_zone.dart';
import '../domain/route_suggestions.dart';
import 'route_error_text.dart';
import 'zone_draft.dart';

/// «Маршруты» tab state: stored routes and suggestions.
///
/// Zones and the log are not owned here: they are read from the zone and
/// log controllers through [zones] / [logEntries], and [inputs] tells when
/// they change. Suggestions are recomputed in memory then (≤ 200 entries).
class RouteController extends ChangeNotifier {
  RouteController({
    RouteRepository? repository,
    required List<GeofenceZone> Function() zones,
    required List<GeofenceLogEntry> Function() logEntries,
    Listenable? inputs,
    DateTime Function() now = DateTime.now,
  }) : _repository = repository ?? RouteRepository(),
       _zones = zones,
       _logEntries = logEntries,
       _inputs = inputs,
       _now = now {
    _zoneIds = _currentZoneIds();
    _inputs?.addListener(_onInputsChanged);
  }

  static const maxRoutes = RouteRules.maxRoutes;

  static const _busyText = 'Дождитесь завершения предыдущего действия';

  final RouteRepository _repository;
  final List<GeofenceZone> Function() _zones;
  final List<GeofenceLogEntry> Function() _logEntries;
  final Listenable? _inputs;
  final DateTime Function() _now;

  /// Everything in storage, including routes whose zone is not loaded yet.
  List<GeofenceRoute> _allRoutes = const [];
  List<RouteDismissal> _dismissals = const [];
  List<GeofenceRoute> _routes = const [];
  List<RouteSuggestion> _suggestions = const [];
  Set<String> _zoneIds = const {};
  bool _initialized = false;
  bool _busy = false;

  /// Bumped by every change of [_allRoutes]: a reload that started earlier
  /// would overwrite a newer local change, so its result is dropped.
  int _routesSeq = 0;
  String? _error;
  bool _disposed = false;

  /// Storage order; only routes with both zones present in [_zones].
  List<GeofenceRoute> get routes => UnmodifiableListView(_routes);
  List<RouteSuggestion> get suggestions => UnmodifiableListView(_suggestions);
  bool get initialized => _initialized;
  bool get busy => _busy;

  /// Error of a non-dialog action (init, delete, suggestion buttons).
  String? get error => _error;

  /// Same count as shown in the list: routes of removed zones are cleaned up
  /// by the zone cascade and `retainZones` on init.
  bool get limitReached => _routes.length >= maxRoutes;
  bool get canAddRoute => _initialized && !_busy && !limitReached && _zones().length >= 2;

  /// Map lines between the zone centers of [routes]. A→B and B→A give the
  /// same line twice; that's fine, it's drawn over itself.
  List<({LatLng from, LatLng to})> get routeLines {
    final zones = _zonesById();
    return [
      for (final r in _routes)
        if ((zones[r.fromZoneId], zones[r.toZoneId]) case (final from?, final to?)) (from: from.center, to: to.center),
    ];
  }

  /// Custom name or «Дом → Работа» by the current zone names.
  String routeName(GeofenceRoute r) => routeDisplayName(r, _zonesById());

  /// The automatic name under a custom one, so the user sees the zones.
  String? customNameSubtitle(GeofenceRoute r) =>
      r.name == null ? null : autoRouteName(r.fromZoneId, r.toZoneId, _zonesById());

  String suggestionTitle(RouteSuggestion s) => autoName(s.fromZoneId, s.toZoneId);

  /// «Дом → Работа»; hint for the name field of the create dialog.
  String autoName(String fromZoneId, String toZoneId) => autoRouteName(fromZoneId, toZoneId, _zonesById());

  /// Stored routes starting or ending at [zoneId]: removed with the zone.
  int routesForZone(String zoneId) => _allRoutes.where((r) => r.fromZoneId == zoneId || r.toZoneId == zoneId).length;

  Future<void> init() async {
    try {
      final seq = ++_routesSeq;
      final routes = await _repository.routes();
      if (seq == _routesSeq) _allRoutes = routes;
      _dismissals = await _repository.dismissals();
    } catch (e) {
      _error = routeErrorText(e);
    }
    _initialized = true;
    _recompute();
    _notify();
  }

  /// `null` on success; otherwise an error text for the dialog. Never touches
  /// [error].
  Future<String?> addRoute({required String fromZoneId, required String toZoneId, String? name}) async {
    // Non-null: the dialog would close as on success otherwise.
    if (_busy) return _busyText;
    _busy = true;
    _notify();
    try {
      final route = await _repository.addRoute(fromZoneId: fromZoneId, toZoneId: toZoneId, name: name);
      _setRoutes([..._allRoutes, route]);
      // The repository has un-hidden the pair as well.
      _dismissals = [
        for (final d in _dismissals)
          if (d.fromZoneId != fromZoneId || d.toZoneId != toZoneId) d,
      ];
      return null;
    } catch (e) {
      // Out of sync with storage: show the real list.
      if (e is DuplicateRouteException || e is RouteLimitReachedException) {
        await _loadRoutes();
      }
      return routeErrorText(e);
    } finally {
      _busy = false;
      _recompute();
      _notify();
    }
  }

  /// Same contract as [addRoute]. Blank [name] means the automatic one.
  Future<String?> renameRoute(String id, String name) async {
    if (_busy) return _busyText;
    _busy = true;
    _notify();
    try {
      final renamed = await _repository.renameRoute(id, name);
      _setRoutes([for (final r in _allRoutes) r.id == id ? renamed : r]);
      return null;
    } catch (e) {
      if (e is RouteNotFoundException) await _loadRoutes();
      return routeErrorText(e);
    } finally {
      _busy = false;
      _recompute();
      _notify();
    }
  }

  /// Local check for the create dialog: error text or `null`. The repository
  /// checks again on save.
  String? validateNewRoute(String? fromZoneId, String? toZoneId) {
    if (fromZoneId == null || toZoneId == null) return null;
    if (fromZoneId == toZoneId) {
      return routeErrorText(const SameZoneRouteException());
    }
    final existing = _allRoutes.where((r) => r.fromZoneId == fromZoneId && r.toZoneId == toZoneId).firstOrNull;
    if (existing != null) {
      return routeErrorText(DuplicateRouteException(existing.id));
    }
    return null;
  }

  /// Length only: a blank name is valid and means the automatic one.
  String? validateRouteName(String name) =>
      name.trim().length > RouteRules.maxNameLength ? routeErrorText(const InvalidRouteNameException()) : null;

  /// Errors go to [error].
  Future<void> deleteRoute(String id) async {
    if (_busy) return;
    _busy = true;
    _error = null;
    _notify();
    try {
      await _repository.removeRoute(id);
      _setRoutes(_allRoutes.where((r) => r.id != id).toList());
    } catch (e) {
      _error = routeErrorText(e);
    } finally {
      _busy = false;
      _recompute();
      _notify();
    }
  }

  /// Creates the route with the automatic name. Errors go to [error].
  Future<void> acceptSuggestion(RouteSuggestion s) async {
    final error = await addRoute(fromZoneId: s.fromZoneId, toZoneId: s.toZoneId);
    if (error == null) return;
    _error = error;
    _notify();
  }

  /// The card disappears at once; then the dismissal is persisted. On error
  /// it stays hidden for this session and [error] is set.
  Future<void> dismissSuggestion(RouteSuggestion s) async {
    _dismissals = [
      ..._dismissals,
      RouteDismissal(fromZoneId: s.fromZoneId, toZoneId: s.toZoneId, dismissedAt: _now().toUtc()),
    ];
    _recompute();
    _notify();
    try {
      await _repository.dismissSuggestion(s.fromZoneId, s.toZoneId);
    } catch (e) {
      _error = routeErrorText(e);
      _notify();
    }
  }

  void dismissError() {
    if (_error == null) return;
    _error = null;
    _notify();
  }

  /// Zones or the log changed. A changed zone set means a zone was added or
  /// removed: `GeofenceRepository` has already cascaded the removal, so the
  /// routes are reloaded.
  void _onInputsChanged() {
    if (_disposed) return;
    final ids = _currentZoneIds();
    final zonesChanged = !setEquals(ids, _zoneIds);
    _zoneIds = ids;
    if (zonesChanged && _initialized) unawaited(_reloadRoutes());
    _recomputeAndNotifyIfChanged();
  }

  Future<void> _reloadRoutes() async {
    await _loadRoutes();
    _recomputeAndNotifyIfChanged();
  }

  /// Best effort. Dropped if routes changed locally meanwhile.
  Future<void> _loadRoutes() async {
    final seq = ++_routesSeq;
    try {
      final routes = await _repository.routes();
      if (seq == _routesSeq) _allRoutes = routes;
    } catch (e) {
      debugPrint('Failed to reload routes: $e');
    }
  }

  void _setRoutes(List<GeofenceRoute> routes) {
    _routesSeq++;
    _allRoutes = routes;
  }

  void _recomputeAndNotifyIfChanged() {
    if (_disposed) return;
    final oldRoutes = _routes;
    final oldSuggestions = _suggestions;
    _recompute();
    if (!listEquals(oldRoutes, _routes) || !listEquals(oldSuggestions, _suggestions)) {
      _notify();
    }
  }

  void _recompute() {
    final zones = _zones();
    final ids = {for (final z in zones) z.id};
    _routes = [
      for (final r in _allRoutes)
        if (ids.contains(r.fromZoneId) && ids.contains(r.toZoneId)) r,
    ];
    // Before init the existing routes are unknown: suggesting them would be
    // wrong.
    _suggestions = !_initialized
        ? const []
        : suggestRoutes(log: _logEntries(), zones: zones, routes: _allRoutes, dismissals: _dismissals, now: _now());
  }

  Set<String> _currentZoneIds() => {for (final z in _zones()) z.id};

  Map<String, GeofenceZone> _zonesById() => {for (final z in _zones()) z.id: z};

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _inputs?.removeListener(_onInputsChanged);
    super.dispose();
  }
}
