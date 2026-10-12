import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/geofence_route.dart';

/// Persists routes and hidden suggestions.
///
/// Only the UI isolate writes; the background callback only calls [load].
/// [SharedPreferencesAsync] for the same reason as the zone storage: no stale
/// cached snapshot across isolates.
class GeofenceRouteStorage {
  GeofenceRouteStorage([SharedPreferencesAsync? prefs]) : _prefs = prefs ?? SharedPreferencesAsync();

  static const routesKey = 'geofence_routes';
  static const dismissalsKey = 'geofence_route_dismissals';

  final SharedPreferencesAsync _prefs;

  /// Routes in insertion order. Corrupted elements are skipped.
  Future<List<GeofenceRoute>> load() => _read(routesKey, GeofenceRoute.fromJson);

  /// Upsert by id: an existing route keeps its position, a new one goes last.
  Future<void> save(GeofenceRoute route) async {
    final routes = await load();
    final index = routes.indexWhere((r) => r.id == route.id);
    if (index == -1) {
      routes.add(route);
    } else {
      routes[index] = route;
    }
    await _writeRoutes(routes);
  }

  /// Unknown [id] is a no-op.
  Future<void> remove(String id) async {
    final routes = await load();
    final before = routes.length;
    routes.removeWhere((r) => r.id == id);
    if (routes.length == before) return;
    await _writeRoutes(routes);
  }

  /// Routes and dismissals starting or ending at [zoneId].
  Future<void> removeForZone(String zoneId) => _removeWhere((from, to) => from == zoneId || to == zoneId);

  /// Drops everything that references a zone outside [zoneIds]. Repairs the
  /// cascade after a crash between deleting a zone and its routes.
  Future<void> retainZones(Set<String> zoneIds) =>
      _removeWhere((from, to) => !zoneIds.contains(from) || !zoneIds.contains(to));

  /// Both keys.
  Future<void> clear() async {
    await _prefs.remove(routesKey);
    await _prefs.remove(dismissalsKey);
  }

  /// Corrupted elements are skipped.
  Future<List<RouteDismissal>> loadDismissals() => _read(dismissalsKey, RouteDismissal.fromJson);

  Future<void> writeDismissals(List<RouteDismissal> dismissals) =>
      _prefs.setStringList(dismissalsKey, dismissals.map((d) => jsonEncode(d.toJson())).toList());

  Future<void> _removeWhere(bool Function(String from, String to) test) async {
    final routes = await load();
    final keptRoutes = [
      for (final r in routes)
        if (!test(r.fromZoneId, r.toZoneId)) r,
    ];
    if (keptRoutes.length != routes.length) await _writeRoutes(keptRoutes);

    final dismissals = await loadDismissals();
    final keptDismissals = [
      for (final d in dismissals)
        if (!test(d.fromZoneId, d.toZoneId)) d,
    ];
    if (keptDismissals.length != dismissals.length) {
      await writeDismissals(keptDismissals);
    }
  }

  Future<void> _writeRoutes(List<GeofenceRoute> routes) =>
      _prefs.setStringList(routesKey, routes.map((r) => jsonEncode(r.toJson())).toList());

  Future<List<T>> _read<T>(String key, T Function(Map<String, dynamic> json) fromJson) async {
    final raw = await _prefs.getStringList(key) ?? const [];
    final items = <T>[];
    for (final item in raw) {
      try {
        items.add(fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (e) {
        debugPrint('Skipping corrupted $key element "$item": $e');
      }
    }
    return items;
  }
}
