import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResetPasswordDto {
  const ResetPasswordDto({
    required this.detail,
  });
  factory ResetPasswordDto.fromJson(Map<String, dynamic> json) => _$ResetPasswordDtoFromJson(json);

  final String detail;
}
