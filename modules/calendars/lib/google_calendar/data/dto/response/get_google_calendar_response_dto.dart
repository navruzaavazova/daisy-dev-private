import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_google_calendar_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GetGoogleCalendarResponseDto {
  const GetGoogleCalendarResponseDto({
    required this.detail,
  });
  factory GetGoogleCalendarResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GetGoogleCalendarResponseDtoFromJson(json);

  final String detail;
}
