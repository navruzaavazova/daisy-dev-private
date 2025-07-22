import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResetPasswordRequestDto {
  const ResetPasswordRequestDto({
    required this.email,
    required this.otpCode,
    required this.newPassword,
    required this.confirmPassword,
  });

  final String email;
  final String otpCode;
  final String newPassword;
  final String confirmPassword;

  Map<String, dynamic> toJson() => _$ResetPasswordRequestDtoToJson(this);
}
