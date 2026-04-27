import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'send_otp_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SendOtpResponse extends BaseResponse<SendOtpDto> {
  SendOtpResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$SendOtpResponseFromJson(json);
}
