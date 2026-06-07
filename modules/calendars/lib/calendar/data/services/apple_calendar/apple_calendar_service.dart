import 'package:calendars/calendars.dart';
import 'package:device_calendar/device_calendar.dart';
import 'package:timezone/timezone.dart';

class AppleCalendarService {
  final DeviceCalendarPlugin _plugin = DeviceCalendarPlugin();

  Future<bool> _ensurePermissions() async {
    var perm = await _plugin.hasPermissions();
    if (perm.data != true) {
      final req = await _plugin.requestPermissions();
      return req.data == true;
    }
    return true;
  }

  Future<List<AppleCalendarModel>> getCalendars() async {
    if (!await _ensurePermissions()) return [];
    final result = await _plugin.retrieveCalendars();
    return (result.data ?? [])
        .map(
          (c) => AppleCalendarModel(
            id: c.id ?? '',
            name: c.name ?? '',
            isReadOnly: c.isReadOnly ?? true,
            isDefault: c.isDefault ?? false,
            accountName: c.accountName ?? '',
            accountType: c.accountType ?? '',
          ),
        )
        .toList();
  }

  Future<List<AppleEventModel>> getEvents(
      String calendarId, DateTime from, DateTime to) async {
    if (!await _ensurePermissions()) return [];
    final result = await _plugin.retrieveEvents(
      calendarId,
      RetrieveEventsParams(
        startDate: from,
        endDate: to,
      ),
    );
    return (result.data ?? [])
        .map(
          (e) => AppleEventModel(
            id: e.eventId ?? '',
            startTime: e.start!,
            endTime: e.end!,
            title: e.title,
          ),
        )
        .toList();
  }

  Future<String?> addEvent({
    required String calendarId,
    required String title,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    final newEvent = Event(
      calendarId,
      title: title,
      start: TZDateTime.from(
        startTime,
        UTC,
      ),
      end: TZDateTime.from(
        endTime,
        UTC,
      ),
    );
    final result = await _plugin.createOrUpdateEvent(newEvent);
    return result?.data;
  }

  Future<String?> editEvent({
    required String calendarId,
    required String eventId,
    required String title,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    final newEvent = Event(
      calendarId,
      eventId: eventId,
      title: title,
      start: TZDateTime.from(
        startTime,
        UTC,
      ),
      end: TZDateTime.from(
        endTime,
        UTC,
      ),
    );
    final result = await _plugin.createOrUpdateEvent(newEvent);
    return result?.data;
  }

  Future<bool> deleteEvent(String calendarId, String eventId) async {
    if (!await _ensurePermissions()) return false;
    final res = await _plugin.deleteEvent(calendarId, eventId);
    return res.isSuccess;
  }
}
