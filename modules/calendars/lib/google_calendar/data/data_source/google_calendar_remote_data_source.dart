import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class GoogleCalendarRemoteDataSource {
  const GoogleCalendarRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<List<GoogleCalendarsDto>?> loadCalendars() async {
    final result = await _apiService.get<GoogleCalendarsResponse>(
      Endpoints.calendarList,
      parser: ObjectParser(
        GoogleCalendarsResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<GetGoogleCalendarDto?> completeAuthorization(
      SendAuthCodeRequestDto request) async {
    final result = await _apiService.post<GetGoogleCalendarResponse>(
      Endpoints.calendarAuthCode,
      body: request.toJson(),
      parser: ObjectParser(
        GetGoogleCalendarResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<GetGoogleCalendarDto?> importEvents(String calendarId) async {
    final result = await _apiService.post<GetGoogleCalendarResponse>(
      "${Endpoints.calendarList}$calendarId/import-events/",
      parser: ObjectParser(
        GetGoogleCalendarResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<GetGoogleCalendarDto?> syncCalendar(String calendarId) async {
    final result = await _apiService.post<GetGoogleCalendarResponse>(
      "${Endpoints.calendarList}$calendarId/sync/",
      parser: ObjectParser(
        GetGoogleCalendarResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<GetGoogleCalendarDto?> unsyncCalendar(String calendarId) async {
    final result = await _apiService.delete<GetGoogleCalendarResponse>(
      "${Endpoints.calendarList}$calendarId/unsync/",
      parser: ObjectParser(
        GetGoogleCalendarResponse.fromJson,
      ),
    );
    return result.data;
  }
}
