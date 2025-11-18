import 'package:calendars/calendars.dart';
import 'package:network/network.dart';

class GoogleCalendarRepositoryImpl implements GoogleCalendarRepository {
  GoogleCalendarRepositoryImpl({
    required GoogleCalendarLocalDataSource local,
    required GoogleCalendarRemoteDataSource remote,
  })  : _local = local,
        _remote = remote;
  final GoogleCalendarLocalDataSource _local;
  final GoogleCalendarRemoteDataSource _remote;

  // -------------------------------------------------------------
  //  AUTHORIZATION
  // -------------------------------------------------------------

  @override
  Future<bool> isAuthorized() async {
    return _local.getAuthorized();
  }

  @override
  Future<GoogleCalendarDetailModel> sendAuthCode(
      GoogleSendAuthCodeUseCaseParams params) async {
    // 1. Получаем serverAuthCode от Google


    // 2. Отправляем его на backend

      final response = await _remote
          .completeAuthorization(SendAuthCodeRequestDto(code: params.code,));
      await _local.saveAuthorized(true);
      return response.toEntity();
    // 3. Сохраняем статус в localStorage
  }

  // -------------------------------------------------------------
  //  CALENDARS
  // -------------------------------------------------------------

  @override
  Future<GoogleCalendarsModel> getGoogleCalendars() async {
    final response = await _remote.loadCalendars();
    return response.toEntity();
  }

  // -------------------------------------------------------------
  //  IMPORT / SYNC / UNSYNC
  // -------------------------------------------------------------

  @override
  Future<GoogleCalendarDetailModel> googleCalendarImportEvents() async {
    final calendarId = _local.getCalendarId();
    if (calendarId == null) {
      throw CustomFailure(title: "CalendarId not selected");
    }

    final response = await _remote.importEvents(calendarId);

    // Сохраняем sync включенным

    return response.toEntity();
  }

  @override
  Future<GoogleCalendarDetailModel> syncGoogleCalendar() async {
    final calendarId = _local.getCalendarId();
    if (calendarId == null) {
      throw CustomFailure(title: "CalendarId not selected");
    }

    final response = await _remote.syncCalendar(calendarId);
        await _local.saveSyncEnabled(true);

    return response.toEntity();
  }

  @override
  Future<GoogleCalendarDetailModel> unSyncGoogleCalendar() async {
    final calendarId = _local.getCalendarId();
    if (calendarId == null) {
      throw CustomFailure(title: "CalendarId not selected");
    }

    final response = await _remote.unsyncCalendar(calendarId);

    // Отключаем sync локально
    await _local.saveSyncEnabled(false);
    await _local.saveCalendarId("");

    return response.toEntity();
  }



  // -------------------------------------------------------------
  //  SELECTED CALENDAR
  // -------------------------------------------------------------
}
