import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/geofence_log_entry.dart';

/// Persists the event log.
///
/// Uses [SharedPreferencesAsync] on purpose: the geofence callback writes from
/// a separate background isolate, and the legacy cached `SharedPreferences`
/// would show the UI isolate a stale snapshot.
class GeofenceLogStorage {
  GeofenceLogStorage([SharedPreferencesAsync? prefs]) : _prefs = prefs ?? SharedPreferencesAsync();

  static const _key = 'geofence_log';

  /// Ignore a repeated identical event of the same zone inside this window.
  /// iOS is known to fire the first event after reboot twice in a row.
  static const _duplicateWindow = Duration(seconds: 30);

  static const _maxEntries = 200;

  final SharedPreferencesAsync _prefs;

  Future<List<GeofenceLogEntry>> load() async {
    final raw = await _prefs.getStringList(_key) ?? const [];
    return raw.map((e) => GeofenceLogEntry.fromJson(jsonDecode(e) as Map<String, dynamic>)).toList();
  }

  /// Returns the accepted (non-duplicate) entries in input order.
  ///
  /// An entry is a duplicate if the latest entry of the same zone (`null`
  /// zone counts as a zone too) — in the log or accepted earlier in this
  /// batch — has the same type and is less than 30 s apart. Comparing per zone
  /// lets overlapping zones fire back to back.
  ///
  /// Single read-modify-write per call.
  Future<List<GeofenceLogEntry>> addAll(List<GeofenceLogEntry> entries) async {
    final existing = await load();

    // Log is newest first, so the first hit per zone is the latest one.
    final latestByZone = <String?, GeofenceLogEntry>{};
    for (final e in existing) {
      latestByZone.putIfAbsent(e.zoneId, () => e);
    }

    final accepted = <GeofenceLogEntry>[];
    for (final entry in entries) {
      final last = latestByZone[entry.zoneId];
      if (last != null &&
          last.type == entry.type &&
          entry.timestamp.difference(last.timestamp).abs() < _duplicateWindow) {
        continue;
      }
      accepted.add(entry);
      latestByZone[entry.zoneId] = entry;
    }
    if (accepted.isEmpty) return accepted;

    final updated = [...accepted.reversed, ...existing].take(_maxEntries);
    await _prefs.setStringList(_key, updated.map((e) => jsonEncode(e.toJson())).toList());
    return accepted;
  }

  /// Returns `false` if the entry was dropped as a duplicate.
  Future<bool> add(GeofenceLogEntry entry) async => (await addAll([entry])).isNotEmpty;

  Future<void> clear() => _prefs.remove(_key);
}
