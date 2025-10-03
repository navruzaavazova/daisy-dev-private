import 'package:calendars/calendars.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  const CalendarRepositoryImpl({
    required AppleCalendarService appleCalendarService,
    required CalendarLocalDataSource calendarLocalDataSource,
  })  : _appleCalendarService = appleCalendarService,
        _calendarLocalDataSource = calendarLocalDataSource;

  final AppleCalendarService _appleCalendarService;
  final CalendarLocalDataSource _calendarLocalDataSource;

  @override
  Future<String?> addEvent(AddEventUseCaseParams params) =>
      _appleCalendarService.addEvent(
        calendarId: params.calendarId,
        title: params.title,
        startTime: params.startTime,
        endTime: params.endTime,
      );

  @override
  Future<List<AppleCalendarModel>> getCalendars() =>
      _appleCalendarService.getCalendars();

  @override
  Future<List<AppleEventModel>> getEvents(
          String calendarId, DateTime from, DateTime to) =>
      _appleCalendarService.getEvents(
        calendarId,
        from,
        to,
      );

  @override
  Future<void> saveCalendar(
    AppleCalendarModel appleCalendar,
  ) =>
      _calendarLocalDataSource.saveAppleCalendarId(
        appleCalendar,
      );

  @override
  Future<bool> deleteEvent(DeleteEventUseCaseParams params) =>
      _appleCalendarService.deleteEvent(params.calendarId, params.eventId);

  @override
  Future<String?> editEvent(EditEventUseCaseParams params) =>
      _appleCalendarService.editEvent(
        calendarId: params.calendarId,
        eventId: params.appleEventModel.id,
        title: params.appleEventModel.title,
        startTime: params.appleEventModel.startTime,
        endTime: params.appleEventModel.endTime,
      );
}
