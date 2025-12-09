import 'package:calendars/calendars.dart';

extension GoogleCalendarsMapper on GoogleCalendarsResponseDto {
  GoogleCalendarsModel toEntity() {
    return GoogleCalendarsModel(
      kind: kind,
      etag: etag,
      id: id,
      summary: summary,
      timeZone: timeZone,
      colorId: colorId,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      selected: selected,
      accessRole: accessRole,
      primary: primary,
    );
  }
}
