import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_out_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class LogOutResponseDto {
  const LogOutResponseDto({
    required this.detail,
  });
  factory LogOutResponseDto.fromJson(Map<String, dynamic> json) =>
      _$LogOutResponseDtoFromJson(json);

  final String detail;
}
