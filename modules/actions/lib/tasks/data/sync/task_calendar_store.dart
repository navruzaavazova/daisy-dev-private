import 'dart:convert';

import 'package:common_base/common_base.dart';

/// Persists the work-task ↔ calendar sync state locally:
///  • whether mirroring is enabled,
///  • the chosen target calendar id,
///  • a map of task id → "calendarId|eventId" so we can later edit/delete the
///    mirrored event.
///
/// Local-only by design — the backend task schema has no external-event-id
/// field yet, so links live on the device.
class TaskCalendarStore {
  TaskCalendarStore({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  static const _sep = '|';

  bool get isEnabled =>
      _localStorage.getBool(LocalStorageKey.workCalendarSyncEnabled) ?? false;

  String? get targetCalendarId =>
      _localStorage.getString(LocalStorageKey.workCalendarSyncTargetId);

  Future<void> setEnabled(bool value) =>
      _localStorage.setBool(LocalStorageKey.workCalendarSyncEnabled, value);

  Future<void> setTarget(String calendarId) =>
      _localStorage.setString(
        LocalStorageKey.workCalendarSyncTargetId,
        calendarId,
      );

  /// The (calendarId, eventId) the task was mirrored into, or null.
  ({String calendarId, String eventId})? linkFor(int taskId) {
    final raw = _readMap()[taskId.toString()];
    if (raw == null) return null;
    final parts = raw.split(_sep);
    if (parts.length != 2) return null;
    return (calendarId: parts[0], eventId: parts[1]);
  }

  Future<void> saveLink(int taskId, String calendarId, String eventId) {
    final map = _readMap();
    map[taskId.toString()] = '$calendarId$_sep$eventId';
    return _writeMap(map);
  }

  Future<void> removeLink(int taskId) {
    final map = _readMap();
    if (map.remove(taskId.toString()) == null) return Future<void>.value();
    return _writeMap(map);
  }

  Map<String, String> _readMap() {
    final raw = _localStorage.getString(LocalStorageKey.workTaskEventMap);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }

  Future<void> _writeMap(Map<String, String> map) =>
      _localStorage.setString(
        LocalStorageKey.workTaskEventMap,
        jsonEncode(map),
      );
}
