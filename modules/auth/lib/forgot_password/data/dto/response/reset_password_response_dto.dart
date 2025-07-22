import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResetPasswordResponseDto {
  const ResetPasswordResponseDto({
    required this.detail,
  });
  factory ResetPasswordResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseDtoFromJson(json);

  final String detail;
}
