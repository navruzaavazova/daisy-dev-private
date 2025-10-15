import 'package:calendars/calendars.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class CalendarRemoteDataSource {
  const CalendarRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<GetGoogleCalendarResponseDto> signUp() async {
    return _apiService.post(
      Endpoints.calendarList,
      parser: ObjectParser(
        GetGoogleCalendarResponseDto.fromJson,
      ),
    );
  }
}
