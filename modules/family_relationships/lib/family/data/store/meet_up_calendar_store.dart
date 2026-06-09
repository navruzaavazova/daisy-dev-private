import 'dart:convert';

import 'package:common_base/common_base.dart';

/// Persists meet-up ↔ device-calendar state locally:
///  • the sync preference (whether to mirror + which calendar), so the Plan
///    Meet-up screen doesn't ask every time;
///  • a map of backend event id → "calendarId|deviceEventId" so a mirrored
///    event can later be removed from the device calendar (on complete/delete).
///
/// Local-only by design — the backend event has no device-event-id field.
class MeetUpCalendarStore {
  const MeetUpCalendarStore({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  static const _sep = '|';

  bool get isEnabled =>
      _localStorage.getBool(LocalStorageKey.meetUpCalendarSyncEnabled) ?? false;

  String? get targetCalendarId =>
      _localStorage.getString(LocalStorageKey.meetUpCalendarSyncTargetId);

  Future<void> save({required bool enabled, String? calendarId}) async {
    await _localStorage.setBool(
      LocalStorageKey.meetUpCalendarSyncEnabled,
      enabled,
    );
    // Keep the last chosen calendar even when disabled, so re-enabling restores
    // the prior target.
    if (calendarId != null && calendarId.isNotEmpty) {
      await _localStorage.setString(
        LocalStorageKey.meetUpCalendarSyncTargetId,
        calendarId,
      );
    }
  }

  /// The (calendarId, deviceEventId) a meet-up was mirrored into, or null.
  ({String calendarId, String deviceEventId})? linkFor(int eventId) {
    final raw = _readMap()[eventId.toString()];
    if (raw == null) return null;
    final parts = raw.split(_sep);
    if (parts.length != 2) return null;
    return (calendarId: parts[0], deviceEventId: parts[1]);
  }

  Future<void> saveLink(int eventId, String calendarId, String deviceEventId) {
    final map = _readMap();
    map[eventId.toString()] = '$calendarId$_sep$deviceEventId';
    return _writeMap(map);
  }

  Future<void> removeLink(int eventId) {
    final map = _readMap();
    if (map.remove(eventId.toString()) == null) return Future<void>.value();
    return _writeMap(map);
  }

  Map<String, String> _readMap() {
    final raw = _localStorage.getString(LocalStorageKey.meetUpEventCalendarMap);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }

  Future<void> _writeMap(Map<String, String> map) => _localStorage.setString(
        LocalStorageKey.meetUpEventCalendarMap,
        jsonEncode(map),
      );
}
