import 'package:flutter/foundation.dart';
import 'package:native_geofence/native_geofence.dart';

import '../domain/geofence_zone.dart';
import '../domain/geofence_zone_exception.dart';
import '../domain/zone_name_rules.dart';
import 'geofence_callback.dart';
import 'geofence_route_storage.dart';
import 'geofence_zone_storage.dart';

/// Outcome of [GeofenceRepository.init].
class ReconcileResult {
  const ReconcileResult({
    this.migratedLegacy = false,
    this.registeredIds = const [],
    this.removedOrphanIds = const [],
    this.failedIds = const [],
  });

  /// The pre-multi-zone [GeofenceZone.legacyId] zone was adopted into storage.
  final bool migratedLegacy;

  /// Zones (re)registered in the OS.
  final List<String> registeredIds;

  /// OS geofences that had no stored zone and were removed.
  final List<String> removedOrphanIds;

  /// Zones whose registration failed; they stay in storage and are retried on
  /// the next init.
  final List<String> failedIds;
}

/// Manages user zones: storage + OS geofence registry.
///
/// Source of truth is [GeofenceZoneStorage]. The OS registry is derived and
/// may silently lose geofences (reinstall, reboot on some OEMs, Play Services
/// data cleared, Auto Backup restore), so [init] reconciles it.
class GeofenceRepository {
  GeofenceRepository({
    NativeGeofenceManager? manager,
    GeofenceZoneStorage? zoneStorage,
    GeofenceRouteStorage? routeStorage,
    DateTime Function() now = DateTime.now,
    String Function()? generateId,
    bool? isAndroid,
  }) : _now = now,
       _isAndroid = isAndroid ?? defaultTargetPlatform == TargetPlatform.android,
       _manager = manager ?? NativeGeofenceManager.instance,
       _zoneStorage = zoneStorage ?? GeofenceZoneStorage(),
       _routeStorage = routeStorage ?? GeofenceRouteStorage(),
       _generateId = generateId ?? generateZoneId;

  /// iOS: 20 regions per app (hard limit); Android: 100. One limit for both.
  static const maxZones = 20;

  // Tolerances for "OS geofence matches the stored zone".
  static const _coordEpsilon = 1e-6;
  static const _radiusEpsilon = 0.5;

  final NativeGeofenceManager _manager;
  final GeofenceZoneStorage _zoneStorage;

  /// Routes reference zones, so zone removal cascades to them.
  final GeofenceRouteStorage _routeStorage;
  final DateTime Function() _now;
  final String Function() _generateId;

  /// On Android `getRegisteredGeofences` reads the plugin's own persistence,
  /// not Play Services, so it can't tell whether GMS still tracks a zone.
  final bool _isAndroid;

  /// `initialize()` + reconcile.
  ///
  /// Errors of `getRegisteredGeofences` / storage reads are rethrown: never
  /// remove anything blindly. Failures to register individual zones end up
  /// in [ReconcileResult.failedIds].
  Future<ReconcileResult> init() async {
    await _manager.initialize();

    final stored = await _zoneStorage.load();
    final registered = await _manager.getRegisteredGeofences();
    final registeredById = {for (final g in registered) g.id: g};

    // Adopt the legacy zone as is: tracking keeps going and re-registering
    // would fire a spurious initial trigger.
    var migratedLegacy = false;
    final legacy = registeredById[GeofenceZone.legacyId];
    if (legacy != null && stored.every((z) => z.id != legacy.id)) {
      final zone = GeofenceZone(
        id: legacy.id,
        name: GeofenceZone.defaultName,
        latitude: legacy.location.latitude,
        longitude: legacy.location.longitude,
        radiusMeters: legacy.radiusMeters,
        createdAt: _now().toUtc(),
      );
      await _zoneStorage.save(zone);
      stored.add(zone);
      migratedLegacy = true;
    }

    final registeredIds = <String>[];
    final failedIds = <String>[];
    for (final zone in stored) {
      // Android: the registry may claim a zone GMS has lost (Play Services
      // data cleared, OEM skipped the boot receiver), so re-register all.
      // Same requestId replaces the old geofence; no initial trigger.
      // iOS: the registry is CLLocationManager.monitoredRegions — trust it.
      final active = registeredById[zone.id];
      if (!_isAndroid && active != null && _matches(zone, active)) continue;
      try {
        await _manager.createGeofence(_toGeofence(zone, initialTrigger: false), onGeofenceEvent);
        registeredIds.add(zone.id);
      } catch (e) {
        debugPrint('Failed to register zone ${zone.id}: $e');
        failedIds.add(zone.id);
      }
    }

    final storedIds = {for (final z in stored) z.id};
    final removedOrphanIds = <String>[];
    for (final id in registeredById.keys) {
      if (storedIds.contains(id)) continue;
      try {
        await _removeFromOs(id);
        removedOrphanIds.add(id);
      } catch (e) {
        debugPrint('Failed to remove orphan geofence $id: $e');
      }
    }

    // Repairs a cascade interrupted by a crash between removing a zone and
    // its routes. Not reached if reading the zones or the OS registry failed.
    try {
      await _routeStorage.retainZones(storedIds);
    } catch (e) {
      debugPrint('Failed to clean up routes of removed zones: $e');
    }

    debugPrint(
      'Reconcile: migrated=$migratedLegacy, registered=$registeredIds, '
      'removed=$removedOrphanIds, failed=$failedIds',
    );
    return ReconcileResult(
      migratedLegacy: migratedLegacy,
      registeredIds: registeredIds,
      removedOrphanIds: removedOrphanIds,
      failedIds: failedIds,
    );
  }

  Future<List<GeofenceZone>> zones() => _zoneStorage.load();

  /// Throws [GeofenceZoneException] on invalid input,
  /// [NativeGeofenceException] if the OS refused the geofence.
  Future<GeofenceZone> addZone({
    required String name,
    required double latitude,
    required double longitude,
    required double radiusMeters,
  }) async {
    final trimmed = validateZoneName(name);
    if (!Location(latitude: latitude, longitude: longitude).isValid) {
      throw const InvalidZoneLocationException();
    }
    // Written this way to reject NaN as well.
    if (!(radiusMeters >= GeofenceZone.minRadiusMeters && radiusMeters <= GeofenceZone.maxRadiusMeters)) {
      throw InvalidZoneRadiusException(radiusMeters);
    }
    final existing = await _zoneStorage.load();
    if (existing.length >= maxZones) {
      throw const ZoneLimitReachedException(maxZones);
    }
    checkZoneNameUnique(existing, trimmed);

    final zone = GeofenceZone(
      id: _generateId(),
      name: trimmed,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      createdAt: _now().toUtc(),
    );
    // Storage first: the initial trigger may arrive before createGeofence
    // returns, and the callback must already find the zone name.
    await _zoneStorage.save(zone);
    try {
      await _manager.createGeofence(_toGeofence(zone, initialTrigger: true), onGeofenceEvent);
    } catch (_) {
      // Rollback must not mask the original error.
      try {
        await _zoneStorage.remove(zone.id);
      } catch (e) {
        debugPrint('Failed to roll back zone ${zone.id}: $e');
      }
      rethrow;
    }
    return zone;
  }

  /// Only the stored name changes; the OS geofence is untouched.
  Future<GeofenceZone> renameZone(String id, String name) async {
    final trimmed = validateZoneName(name);
    final zones = await _zoneStorage.load();
    final zone = zones.where((z) => z.id == id).firstOrNull;
    if (zone == null) throw ZoneNotFoundException(id);
    checkZoneNameUnique(zones.where((z) => z.id != id), trimmed);

    final renamed = zone.copyWith(name: trimmed);
    await _zoneStorage.save(renamed);
    return renamed;
  }

  /// OS first, then storage, so a late event can still resolve the name.
  /// If the OS fails, storage is left intact and the error is rethrown.
  /// Routes and hidden suggestions of the zone go too; journal entries stay.
  Future<void> removeZone(String id) async {
    final zones = await _zoneStorage.loadById();
    if (!zones.containsKey(id)) return;
    await _removeFromOs(id);
    await _zoneStorage.remove(id);
    // The zone is gone already; leftovers are cleaned up on the next init.
    try {
      await _routeStorage.removeForZone(id);
    } catch (e) {
      debugPrint('Failed to remove routes of zone $id: $e');
    }
  }

  Future<void> removeAllZones() async {
    await _manager.removeAllGeofences();
    await _zoneStorage.clear();
    try {
      await _routeStorage.clear();
    } catch (e) {
      debugPrint('Failed to remove routes: $e');
    }
  }

  /// `geofenceNotFound` (Android) means it's already gone — fine for us.
  Future<void> _removeFromOs(String id) async {
    try {
      await _manager.removeGeofenceById(id);
    } on NativeGeofenceException catch (e) {
      if (e.code != NativeGeofenceErrorCode.geofenceNotFound) rethrow;
    }
  }

  static bool _matches(GeofenceZone zone, ActiveGeofence active) =>
      (zone.latitude - active.location.latitude).abs() <= _coordEpsilon &&
      (zone.longitude - active.location.longitude).abs() <= _coordEpsilon &&
      (zone.radiusMeters - active.radiusMeters).abs() <= _radiusEpsilon;

  static Geofence _toGeofence(GeofenceZone zone, {required bool initialTrigger}) => Geofence(
    id: zone.id,
    location: Location(latitude: zone.latitude, longitude: zone.longitude),
    radiusMeters: zone.radiusMeters,
    triggers: const {GeofenceEvent.enter, GeofenceEvent.exit},
    // Initial trigger only for a freshly added zone: confirms that
    // registration works. Reconcile re-registers silently.
    iosSettings: IosGeofenceSettings(initialTrigger: initialTrigger),
    androidSettings: AndroidGeofenceSettings(
      initialTriggers: initialTrigger ? const {GeofenceEvent.enter} : const {},
      // Fastest delivery the OS allows; the actual latency is up to it.
      notificationResponsiveness: Duration.zero,
    ),
  );
}
