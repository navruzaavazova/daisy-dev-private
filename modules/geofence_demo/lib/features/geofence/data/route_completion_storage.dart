import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/geofence_route.dart';
import '../domain/route_completion.dart';

/// Persists route completions, separately from the event log: a new
/// `GeofenceLogType` would break the whole log for an older build after a
/// rollback, and completions would push zone events out of its limit.
///
/// Written by the background callback, read by the UI isolate.
class RouteCompletionStorage {
  RouteCompletionStorage([SharedPreferencesAsync? prefs]) : _prefs = prefs ?? SharedPreferencesAsync();

  static const storageKey = 'geofence_route_log';

  final SharedPreferencesAsync _prefs;

  /// Newest first. Corrupted elements are skipped.
  Future<List<RouteCompletion>> load() async {
    final raw = await _prefs.getStringList(storageKey) ?? const [];
    final items = <RouteCompletion>[];
    for (final item in raw) {
      try {
        items.add(RouteCompletion.fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (e) {
        debugPrint('Skipping corrupted route completion "$item": $e');
      }
    }
    return items;
  }

  /// Returns the accepted items in input order.
  ///
  /// A duplicate has the same `routeId` and `departedAt` (same moment) as an
  /// item in storage or accepted earlier in this batch: one departure counts
  /// once even if two callbacks race. Single read-modify-write, at most
  /// [RouteRules.maxCompletions] kept.
  Future<List<RouteCompletion>> addAll(List<RouteCompletion> items) async {
    final existing = await load();
    final seen = [...existing];
    final accepted = <RouteCompletion>[];
    for (final item in items) {
      final duplicate = seen.any((c) => c.routeId == item.routeId && c.departedAt.isAtSameMomentAs(item.departedAt));
      if (duplicate) continue;
      accepted.add(item);
      seen.add(item);
    }
    if (accepted.isEmpty) return accepted;

    final updated = [...accepted.reversed, ...existing].take(RouteRules.maxCompletions);
    await _prefs.setStringList(storageKey, updated.map((c) => jsonEncode(c.toJson())).toList());
    return accepted;
  }

  Future<void> clear() => _prefs.remove(storageKey);
}
