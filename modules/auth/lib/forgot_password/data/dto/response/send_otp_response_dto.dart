import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SendOtpResponseDto {
  const SendOtpResponseDto({
    required this.detail,
    required this.email,
  });
  factory SendOtpResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SendOtpResponseDtoFromJson(json);

  final String detail;
  final String email;
}
