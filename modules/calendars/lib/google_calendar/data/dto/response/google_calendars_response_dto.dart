import 'package:calendars/calendars.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'google_calendars_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoogleCalendarsResponseDto {
  const GoogleCalendarsResponseDto({
    required this.calendars,
  });
  factory GoogleCalendarsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GoogleCalendarsResponseDtoFromJson(json);

  final List<GoogleCalendarsDto> calendars;
}
