import 'dart:isolate';
import 'dart:ui';

import 'package:common_base/common_base.dart' show FeatureFlags;
import 'package:flutter/foundation.dart';
import 'package:native_geofence/native_geofence.dart';

import '../../../core/notifications/notification_service.dart';
import '../domain/geofence_log_entry.dart';
import '../domain/geofence_zone.dart';
import '../domain/route_texts.dart';
import '../domain/route_transitions.dart';
import 'geofence_log_storage.dart';
import 'geofence_route_storage.dart';
import 'geofence_zone_storage.dart';
import 'route_completion_storage.dart';

/// Port the UI isolate listens on to refresh the log live while it's open.
const geofenceEventsPortName = 'geofence_events_port';

typedef GeofenceNotifier = Future<void> Function({required int id, required String title});

/// Invoked by the OS (via native_geofence) in a background isolate — also when
/// the app is minimized, the screen is locked, or the process was killed.
///
/// No app state, DI or UI here: everything is created from scratch. Zones and
/// routes are only read here; the native manager is never touched from this
/// isolate.
@pragma('vm:entry-point')
Future<void> onGeofenceEvent(GeofenceCallbackParams params) async {
  // Prod build installed over a demo build: zones stay registered in the OS
  // until removed/reboot. Never log or notify without the flag.
  if (!FeatureFlags.geofenceDemo) return;

  // The marker literal is what scripts/build_ipa.sh looks for in the binary.
  debugPrint('Geofence event [${FeatureFlags.geofenceDemoMarker}]: $params');

  final entries = await handleGeofenceEvent(
    params,
    logStorage: GeofenceLogStorage(),
    zoneStorage: GeofenceZoneStorage(),
    routeStorage: GeofenceRouteStorage(),
    completionStorage: RouteCompletionStorage(),
    suppressInitialExit: defaultTargetPlatform == TargetPlatform.iOS,
    notify: ({required id, required title}) async {
      final notifications = NotificationService.instance;
      await notifications.init();
      await notifications.show(id: id, title: title);
    },
  );
  if (entries.isEmpty) return;

  IsolateNameServer.lookupPortByName(geofenceEventsPortName)?.send(entries.first.type.name);
}

/// Platform-free part of [onGeofenceEvent], extracted for tests.
///
/// One log entry and one notification per zone in [params], then one
/// notification per route completed by this event. Returns the accepted
/// (non-duplicate) entries; empty if the event was ignored.
///
/// [suppressInitialExit] (iOS): right after a zone is created outside of it,
/// iOS answers the initial state request with `outside`, which the plugin
/// reports as an exit. That is not a real crossing and would start routes, so
/// an exit is dropped while the zone is younger than [initialExitWindow] and
/// has no log entries yet.
@visibleForTesting
Future<List<GeofenceLogEntry>> handleGeofenceEvent(
  GeofenceCallbackParams params, {
  required GeofenceLogStorage logStorage,
  required GeofenceZoneStorage zoneStorage,
  required GeofenceRouteStorage routeStorage,
  required RouteCompletionStorage completionStorage,
  required GeofenceNotifier notify,
  bool suppressInitialExit = false,
  DateTime Function() now = DateTime.now,
}) async {
  final type = switch (params.event) {
    GeofenceEvent.enter => GeofenceLogType.enter,
    GeofenceEvent.exit => GeofenceLogType.exit,
    // Dwell is not registered, ignore defensively.
    _ => null,
  };
  if (type == null) return const [];

  // UTC: a local ISO string has no offset and would shift after a time zone
  // or DST change, breaking transition matching.
  final at = now().toUtc();

  // Names are nice to have: without them we fall back to generic texts.
  var zones = const <String, GeofenceZone>{};
  try {
    zones = await zoneStorage.loadById();
  } catch (e, s) {
    debugPrint('Failed to load zones: $e\n$s');
  }

  // Android may report several zones at once; iOS one per call. An empty list
  // still produces one zone-less entry so the event isn't lost.
  final ids = params.geofences.map((g) => g.id).toSet();
  var targets = ids.isEmpty ? const <String?>[null] : ids.toList();

  if (suppressInitialExit && type == GeofenceLogType.exit) {
    final initial = await _initialExitZoneIds(targets, zones: zones, at: at, logStorage: logStorage);
    if (initial.isNotEmpty) {
      debugPrint('Ignored initial exit for just created zones: $initial');
      targets = targets.where((id) => !initial.contains(id)).toList();
      if (targets.isEmpty) return const [];
    }
  }

  final entries = [
    for (final zoneId in targets)
      GeofenceLogEntry(
        type: type,
        timestamp: at,
        zoneId: zoneId,
        zoneName: zones[zoneId]?.name,
        latitude: params.location?.latitude,
        longitude: params.location?.longitude,
      ),
  ];

  // Log and notify independently: one failing must not swallow the other.
  // A duplicate notification is better than a lost one.
  var accepted = entries;
  var persisted = false;
  try {
    accepted = await logStorage.addAll(entries);
    persisted = true;
  } catch (e, s) {
    debugPrint('Failed to persist geofence event: $e\n$s');
  }

  for (final entry in accepted) {
    try {
      await notify(
        id: geofenceNotificationId(entry.zoneId, entry.type, entry.timestamp),
        title: geofenceNotificationTitle(entry.type, entry.zoneName),
      );
    } catch (e, s) {
      debugPrint('Failed to show geofence notification: $e\n$s');
    }
  }

  // Routes need the event in the log; a duplicate completes nothing new.
  if (persisted && accepted.isNotEmpty) {
    try {
      await _handleRoutes(
        at: at,
        zones: zones,
        logStorage: logStorage,
        routeStorage: routeStorage,
        completionStorage: completionStorage,
        notify: notify,
      );
    } catch (e, s) {
      debugPrint('Failed to process routes: $e\n$s');
    }
  }
  return accepted;
}

/// How long after creation a first exit counts as the initial state report.
@visibleForTesting
const initialExitWindow = Duration(seconds: 60);

/// Zones from [targets] whose exit is the answer to the initial state request
/// rather than a crossing: known, just created and never seen in the log.
///
/// If the log can't be read nothing is suppressed: a false exit is better
/// than a lost real one.
Future<Set<String>> _initialExitZoneIds(
  List<String?> targets, {
  required Map<String, GeofenceZone> zones,
  required DateTime at,
  required GeofenceLogStorage logStorage,
}) async {
  // A negative age (the clock moved back) says nothing about freshness.
  bool isFresh(GeofenceZone zone) {
    final age = at.difference(zone.createdAt);
    return !age.isNegative && age < initialExitWindow;
  }

  final fresh = {
    for (final id in targets.nonNulls)
      if (zones[id] case final zone? when isFresh(zone)) id,
  };
  if (fresh.isEmpty) return fresh;
  try {
    final logged = {for (final e in await logStorage.load()) e.zoneId};
    return fresh.difference(logged);
  } catch (e, s) {
    debugPrint('Failed to read the log for the initial exit check: $e\n$s');
    return const {};
  }
}

/// After the zone notifications, so a route failure can't affect them.
/// Read-only for routes: completions are the only thing written.
Future<void> _handleRoutes({
  required DateTime at,
  required Map<String, GeofenceZone> zones,
  required GeofenceLogStorage logStorage,
  required GeofenceRouteStorage routeStorage,
  required RouteCompletionStorage completionStorage,
  required GeofenceNotifier notify,
}) async {
  final routes = await routeStorage.load();
  if (routes.isEmpty) return;
  // Already contains the accepted entries.
  final log = await logStorage.load();
  final completions = findRouteCompletions(routes: routes, log: log, at: at, zonesById: zones);
  if (completions.isEmpty) return;

  // A lost record is better than a lost notification.
  var fresh = completions;
  try {
    fresh = await completionStorage.addAll(completions);
  } catch (e, s) {
    debugPrint('Failed to persist route completions: $e\n$s');
  }

  for (final c in fresh) {
    debugPrint('Route completed: ${c.routeId} in ${c.duration.inMinutes}m');
    try {
      await notify(
        id: routeNotificationId(c.routeId, c.departedAt),
        title: routeCompletedTitle(c.routeName, c.duration),
      );
    } catch (e, s) {
      debugPrint('Failed to show route notification: $e\n$s');
    }
  }
}

@visibleForTesting
String geofenceNotificationTitle(GeofenceLogType type, String? zoneName) {
  final base = switch (type) {
    GeofenceLogType.enter => 'Вы вошли в зону',
    GeofenceLogType.exit => 'Вы вышли из зоны',
  };
  return zoneName == null ? base : '$base «$zoneName»';
}

/// Stable per (zone, type, time) so overlapping zones don't replace each
/// other in the shade.
///
/// 32-bit FNV-1a over UTF-16 code units, not [String.hashCode]: the latter
/// isn't guaranteed to be stable across isolates or runs.
@visibleForTesting
int geofenceNotificationId(String? zoneId, GeofenceLogType type, DateTime at) =>
    _fnv1a('${zoneId ?? ''}|${type.name}|${at.millisecondsSinceEpoch}') & 0x7FFFFFFF;

/// Stable per (route, departure): a repeated callback for the same
/// completion replaces the notification instead of adding one.
@visibleForTesting
int routeNotificationId(String routeId, DateTime departedAt) =>
    _fnv1a('route|$routeId|${departedAt.millisecondsSinceEpoch}') & 0x7FFFFFFF;

/// 32-bit FNV-1a over UTF-16 code units.
int _fnv1a(String key) {
  const fnvPrime = 0x01000193;
  var hash = 0x811C9DC5;
  for (final unit in key.codeUnits) {
    hash ^= unit;
    hash = (hash * fnvPrime) & 0xFFFFFFFF;
  }
  return hash;
}

/// Registers the receiving side of [geofenceEventsPortName] in the UI isolate.
ReceivePort registerGeofenceEventsPort() {
  final port = ReceivePort();
  IsolateNameServer.removePortNameMapping(geofenceEventsPortName);
  IsolateNameServer.registerPortWithName(port.sendPort, geofenceEventsPortName);
  return port;
}
