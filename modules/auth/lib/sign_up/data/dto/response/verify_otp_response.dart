import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'verify_otp_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class VerifyOtpResponse extends BaseResponse<VerifyOtpDto> {
  VerifyOtpResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpResponseFromJson(json);
}
