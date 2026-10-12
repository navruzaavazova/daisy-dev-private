import 'package:flutter/foundation.dart';

import '../domain/geofence_route.dart';
import '../domain/geofence_route_exception.dart';
import 'geofence_route_storage.dart';
import 'geofence_zone_storage.dart';

/// Manages routes between zones. Storage only: routes have no OS side.
///
/// Cascade deletion with zones lives in `GeofenceRepository`.
class RouteRepository {
  RouteRepository({
    GeofenceZoneStorage? zoneStorage,
    GeofenceRouteStorage? routeStorage,
    DateTime Function() now = DateTime.now,
    String Function()? generateId,
  }) : _now = now,
       _zoneStorage = zoneStorage ?? GeofenceZoneStorage(),
       _routeStorage = routeStorage ?? GeofenceRouteStorage(),
       _generateId = generateId ?? generateRouteId;

  static const maxRoutes = RouteRules.maxRoutes;

  final GeofenceZoneStorage _zoneStorage;
  final GeofenceRouteStorage _routeStorage;
  final DateTime Function() _now;
  final String Function() _generateId;

  Future<List<GeofenceRoute>> routes() => _routeStorage.load();

  Future<List<RouteDismissal>> dismissals() => _routeStorage.loadDismissals();

  /// Checks in order: same zone, both zones exist, name, limit, duplicate pair.
  /// Throws [GeofenceRouteException]. Also un-hides the pair's suggestion.
  Future<GeofenceRoute> addRoute({required String fromZoneId, required String toZoneId, String? name}) async {
    if (fromZoneId == toZoneId) throw const SameZoneRouteException();
    final zones = await _zoneStorage.loadById();
    for (final id in [fromZoneId, toZoneId]) {
      if (!zones.containsKey(id)) throw RouteZoneNotFoundException(id);
    }
    final normalized = normalizeRouteName(name, autoRouteName(fromZoneId, toZoneId, zones));
    final existing = await _routeStorage.load();
    if (existing.length >= maxRoutes) {
      throw const RouteLimitReachedException(maxRoutes);
    }
    final duplicate = existing.where((r) => r.fromZoneId == fromZoneId && r.toZoneId == toZoneId).firstOrNull;
    if (duplicate != null) throw DuplicateRouteException(duplicate.id);

    final route = GeofenceRoute(
      id: _generateId(),
      fromZoneId: fromZoneId,
      toZoneId: toZoneId,
      name: normalized,
      createdAt: _now().toUtc(),
    );
    await _routeStorage.save(route);

    // Best effort: a stale dismissal of an existing route is harmless.
    try {
      final dismissals = await _routeStorage.loadDismissals();
      final kept = [
        for (final d in dismissals)
          if (d.fromZoneId != fromZoneId || d.toZoneId != toZoneId) d,
      ];
      if (kept.length != dismissals.length) {
        await _routeStorage.writeDismissals(kept);
      }
    } catch (e) {
      debugPrint('Failed to clear dismissal of $fromZoneId → $toZoneId: $e');
    }
    return route;
  }

  /// [name] is normalized as in [addRoute]; blank or `null` means automatic.
  Future<GeofenceRoute> renameRoute(String id, String? name) async {
    final routes = await _routeStorage.load();
    final route = routes.where((r) => r.id == id).firstOrNull;
    if (route == null) throw RouteNotFoundException(id);
    final zones = await _zoneStorage.loadById();
    final normalized = normalizeRouteName(name, autoRouteName(route.fromZoneId, route.toZoneId, zones));
    final renamed = route.copyWith(name: () => normalized);
    await _routeStorage.save(renamed);
    return renamed;
  }

  /// Unknown [id] is a no-op. Completions in the journal are kept.
  Future<void> removeRoute(String id) => _routeStorage.remove(id);

  /// Hides the pair's suggestion for [RouteRules.dismissFor]; expired
  /// dismissals are dropped on the way.
  Future<void> dismissSuggestion(String fromZoneId, String toZoneId) async {
    final now = _now().toUtc();
    final dismissals = await _routeStorage.loadDismissals();
    final kept = [
      for (final d in dismissals)
        if (now.difference(d.dismissedAt) < RouteRules.dismissFor &&
            (d.fromZoneId != fromZoneId || d.toZoneId != toZoneId))
          d,
    ];
    kept.add(RouteDismissal(fromZoneId: fromZoneId, toZoneId: toZoneId, dismissedAt: now));
    await _routeStorage.writeDismissals(kept);
  }
}
