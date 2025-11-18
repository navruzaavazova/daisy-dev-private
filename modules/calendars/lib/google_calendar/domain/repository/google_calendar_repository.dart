import 'package:calendars/calendars.dart';

abstract interface class GoogleCalendarRepository {
  Future<bool> isAuthorized();
  Future<GoogleCalendarDetailModel> sendAuthCode(
      GoogleSendAuthCodeUseCaseParams params);

  Future<GoogleCalendarDetailModel> googleCalendarImportEvents();

  Future<GoogleCalendarsModel> getGoogleCalendars();

  Future<GoogleCalendarDetailModel> syncGoogleCalendar();

  Future<GoogleCalendarDetailModel> unSyncGoogleCalendar();
}
