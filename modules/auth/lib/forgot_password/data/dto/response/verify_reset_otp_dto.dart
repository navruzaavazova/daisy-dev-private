import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_reset_otp_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VerifyResetOtpDto {
  const VerifyResetOtpDto({
    required this.detail,
    required this.otpValid,
  });
  factory VerifyResetOtpDto.fromJson(Map<String, dynamic> json) => _$VerifyResetOtpDtoFromJson(json);

  final String detail;
  final bool otpValid;
}
