import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class GoogleCalendarRemoteDataSource {
  const GoogleCalendarRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<List<GoogleCalendarsResponseDto>> loadCalendars() {
    return _apiService.get(
      Endpoints.calendarList,
      parser: ListParser(GoogleCalendarsResponseDto.fromJson),
    );
  }

  Future<GetGoogleCalendarResponseDto> completeAuthorization(SendAuthCodeRequestDto request) {
    return _apiService.post(
      Endpoints.calendarAuthCode,
      body: request.toJson(),
      parser: ObjectParser(GetGoogleCalendarResponseDto.fromJson),
    );
  }

  Future<GetGoogleCalendarResponseDto> importEvents(String calendarId) {
    return _apiService.post(
      "${Endpoints.calendarList}$calendarId/import-events/",
      parser: ObjectParser(GetGoogleCalendarResponseDto.fromJson),
    );
  }

  Future<GetGoogleCalendarResponseDto> syncCalendar(String calendarId) {
    return _apiService.post(
      "${Endpoints.calendarList}$calendarId/sync/",
      parser: ObjectParser(GetGoogleCalendarResponseDto.fromJson),
    );
  }

  Future<GetGoogleCalendarResponseDto> unsyncCalendar(String calendarId) {
    return _apiService.delete(
      "${Endpoints.calendarList}$calendarId/unsync/",
      parser: ObjectParser(GetGoogleCalendarResponseDto.fromJson),
    );
  }
}
