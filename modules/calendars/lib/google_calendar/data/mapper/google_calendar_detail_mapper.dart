import 'package:calendars/calendars.dart';

extension GoogleCalendarDetailMapper on GetGoogleCalendarDto {
  GoogleCalendarDetailModel toEntity() {
    return GoogleCalendarDetailModel(
      detail: detail,
    );
  }
}
