import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'verify_reset_otp_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class VerifyResetOtpResponse extends BaseResponse<VerifyResetOtpDto> {
  VerifyResetOtpResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory VerifyResetOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyResetOtpResponseFromJson(json);
}
