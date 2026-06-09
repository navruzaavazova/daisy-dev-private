import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SendOtpDto {
  const SendOtpDto({
    required this.email,
    this.detail,
  });
  factory SendOtpDto.fromJson(Map<String, dynamic> json) => _$SendOtpDtoFromJson(json);

  final String? detail;
  final String email;
}
