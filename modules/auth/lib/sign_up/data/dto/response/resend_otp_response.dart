import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_otp_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ResendOtpResponse {
  ResendOtpResponse({
    required this.success,
    required this.message,
  });

  factory ResendOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$ResendOtpResponseFromJson(json);

  final bool success;
  final String message;
}
