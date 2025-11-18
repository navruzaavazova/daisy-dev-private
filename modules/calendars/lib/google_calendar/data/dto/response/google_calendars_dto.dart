import 'package:freezed_annotation/freezed_annotation.dart';

part 'google_calendars_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoogleCalendarsDto {
  const GoogleCalendarsDto({
    required this.id,
    required this.summary,
  });
  factory GoogleCalendarsDto.fromJson(Map<String, dynamic> json) =>
      _$GoogleCalendarsDtoFromJson(json);

  final String id;
  final String summary;
}
