import 'package:common_base/services/storage/local/local_storage.dart';
import 'package:common_base/services/storage/local/local_storage_key.dart';

/// Single source of truth for device-calendar mirroring preferences, managed
/// from the "Calendar Sync" settings screen and read by both the work-task and
/// family-meet-up sync flows.
///
/// Deliberately split into two axes:
///  • one **shared destination calendar** ([targetCalendarId]) — the singleton
///    everyone mirrors into, so the user picks a calendar once;
///  • two **independent enable flags** ([workEnabled], [familyEnabled]) — so a
///    user can sync only work tasks, only family meet-ups, or both.
///
/// The per-domain stores ([TaskCalendarStore], [MeetUpCalendarStore]) keep their
/// own task↔event / meet-up↔event link maps; only the *preference* lives here.
class CalendarSyncStore {
  const CalendarSyncStore({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  /// The shared calendar every synced item is mirrored into, or null if the
  /// user hasn't picked one yet.
  String? get targetCalendarId =>
      _localStorage.getString(LocalStorageKey.calendarSyncTargetId);

  Future<void> setTargetCalendarId(String calendarId) =>
      _localStorage.setString(
        LocalStorageKey.calendarSyncTargetId,
        calendarId,
      );

  bool get workEnabled =>
      _localStorage.getBool(LocalStorageKey.workCalendarSyncEnabled) ?? false;

  Future<void> setWorkEnabled(bool value) =>
      _localStorage.setBool(LocalStorageKey.workCalendarSyncEnabled, value);

  bool get familyEnabled =>
      _localStorage.getBool(LocalStorageKey.meetUpCalendarSyncEnabled) ?? false;

  Future<void> setFamilyEnabled(bool value) =>
      _localStorage.setBool(LocalStorageKey.meetUpCalendarSyncEnabled, value);

  /// Persist a full settings edit in one call. Keeps the last chosen calendar
  /// even when both toggles are off, so re-enabling restores the prior target.
  Future<void> save({
    required bool workEnabled,
    required bool familyEnabled,
    String? targetCalendarId,
  }) async {
    await setWorkEnabled(workEnabled);
    await setFamilyEnabled(familyEnabled);
    if (targetCalendarId != null && targetCalendarId.isNotEmpty) {
      await setTargetCalendarId(targetCalendarId);
    }
  }
}
