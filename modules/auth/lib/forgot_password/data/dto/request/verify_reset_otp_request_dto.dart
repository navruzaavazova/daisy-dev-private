import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_reset_otp_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VerifyResetOtpRequestDto {
  const VerifyResetOtpRequestDto({required this.email, required this.otpCode});

  final String email;
  final String otpCode;

  Map<String, dynamic> toJson() => _$VerifyResetOtpRequestDtoToJson(this);
}
