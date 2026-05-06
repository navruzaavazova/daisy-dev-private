import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_otp_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ResendOtpRequestDto {
  const ResendOtpRequestDto({
    required this.email,
  });

  final String email;

  Map<String, dynamic> toJson() => _$ResendOtpRequestDtoToJson(this);
}
