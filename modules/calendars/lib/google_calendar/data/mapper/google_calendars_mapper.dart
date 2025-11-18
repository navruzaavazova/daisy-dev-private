import 'package:calendars/calendars.dart';
import 'package:calendars/google_calendar/data/mapper/google_calendar_mapper.dart';

extension GoogleCalendarsMapper on GoogleCalendarsResponseDto {
  GoogleCalendarsModel toEntity() {
    return GoogleCalendarsModel(
        calendars: calendars.map((e) => e.toEntity()).toList());
  }
}
