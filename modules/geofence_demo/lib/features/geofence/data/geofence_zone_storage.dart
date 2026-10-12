import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/geofence_zone.dart';

/// Persists user zones. This is the source of truth; the OS registry is
/// derived from it on `GeofenceRepository.init`.
///
/// Only the UI isolate writes; the background callback only reads (to resolve
/// zone names), hence [SharedPreferencesAsync] — no stale cached snapshot.
class GeofenceZoneStorage {
  GeofenceZoneStorage([SharedPreferencesAsync? prefs]) : _prefs = prefs ?? SharedPreferencesAsync();

  static const storageKey = 'geofence_zones';

  final SharedPreferencesAsync _prefs;

  /// Zones in insertion order.
  ///
  /// A corrupted element is skipped rather than failing the whole read:
  /// otherwise reconcile would treat every zone as an orphan and wipe them
  /// from the OS. Errors of the prefs themselves are rethrown.
  Future<List<GeofenceZone>> load() async {
    final raw = await _prefs.getStringList(storageKey) ?? const [];
    final zones = <GeofenceZone>[];
    for (final item in raw) {
      try {
        zones.add(GeofenceZone.fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (e) {
        debugPrint('Skipping corrupted zone "$item": $e');
      }
    }
    return zones;
  }

  Future<Map<String, GeofenceZone>> loadById() async => {for (final zone in await load()) zone.id: zone};

  /// Upsert by id: an existing zone keeps its position, a new one goes last.
  /// Like [remove], rewrites the list and drops corrupted elements for good.
  Future<void> save(GeofenceZone zone) async {
    final zones = await load();
    final index = zones.indexWhere((z) => z.id == zone.id);
    if (index == -1) {
      zones.add(zone);
    } else {
      zones[index] = zone;
    }
    await _write(zones);
  }

  /// Unknown [id] is a no-op.
  Future<void> remove(String id) async {
    final zones = await load();
    final before = zones.length;
    zones.removeWhere((z) => z.id == id);
    if (zones.length == before) return;
    await _write(zones);
  }

  Future<void> clear() => _prefs.remove(storageKey);

  Future<void> _write(List<GeofenceZone> zones) =>
      _prefs.setStringList(storageKey, zones.map((z) => jsonEncode(z.toJson())).toList());
}
