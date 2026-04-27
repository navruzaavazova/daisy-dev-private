import 'package:calendars/calendars.dart';

abstract interface class GoogleCalendarRepository {
  Future<bool> isAuthorized();
  Future<GoogleCalendarDetailModel?> sendAuthCode(
      GoogleSendAuthCodeUseCaseParams params);

  Future<GoogleCalendarDetailModel?> googleCalendarImportEvents();

  Future<List<GoogleCalendarsModel>?> getGoogleCalendars();

  Future<GoogleCalendarDetailModel?> syncGoogleCalendar();

  Future<GoogleCalendarDetailModel?> unSyncGoogleCalendar();
  Future<void> saveGoogleCalendar(String id);
  String? getSavedCalendar();
}
