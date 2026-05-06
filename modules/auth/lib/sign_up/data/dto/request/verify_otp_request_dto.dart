import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_otp_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VerifyOtpRequestDto {
  const VerifyOtpRequestDto({
    required this.email,
    required this.otpCode,
  });

  final String email;
  final String otpCode;

  Map<String, dynamic> toJson() => _$VerifyOtpRequestDtoToJson(this);
}
