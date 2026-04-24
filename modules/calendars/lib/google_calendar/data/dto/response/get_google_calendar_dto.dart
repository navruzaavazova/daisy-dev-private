import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_google_calendar_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GetGoogleCalendarDto {
  const GetGoogleCalendarDto({
    required this.detail,
  });
  factory GetGoogleCalendarDto.fromJson(Map<String, dynamic> json) => _$GetGoogleCalendarDtoFromJson(json);

  final String detail;
}
