import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_otp_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VerifyOtpDto {
  const VerifyOtpDto({
    required this.detail,
    required this.otpValid,
  });
  factory VerifyOtpDto.fromJson(Map<String, dynamic> json) => _$VerifyOtpDtoFromJson(json);

  final String detail;
  final bool otpValid;
}
