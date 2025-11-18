import 'package:calendars/calendars.dart';

extension GoogleCalendarMapper on GoogleCalendarsDto {
  GoogleCalendarModel toEntity() {
    return GoogleCalendarModel(id: id, summary: summary);
  }
}
