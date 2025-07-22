import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_otp_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VerifyOtpResponseDto {
  const VerifyOtpResponseDto({
    required this.detail,
    required this.otpValid,
  });
  factory VerifyOtpResponseDto.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseDtoFromJson(json);

  final String detail;
  final bool otpValid;
}
