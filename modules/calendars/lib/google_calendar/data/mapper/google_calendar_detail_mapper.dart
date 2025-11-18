
import 'package:calendars/calendars.dart';

extension GoogleCalendarDetailMapper on GetGoogleCalendarResponseDto {
  GoogleCalendarDetailModel toEntity() {
    return GoogleCalendarDetailModel(
      detail: detail,
    );
  }
}
