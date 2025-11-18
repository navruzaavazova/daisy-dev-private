import 'package:calendars/calendars.dart';

abstract interface class CalendarRepository {
  Future<List<AppleCalendarModel>> getCalendars();
  Future<List<AppleEventModel>> getEvents(
    String calendarId,
    DateTime from,
    DateTime to,
  );
  Future<String?> addEvent(
    AddEventUseCaseParams params
  );
  Future<void> saveCalendar(
    AppleCalendarModel appleCalendar,
  );
  Future<String?> editEvent(
    EditEventUseCaseParams params
  );
  Future<bool> deleteEvent(
    DeleteEventUseCaseParams params
  );

  


}
