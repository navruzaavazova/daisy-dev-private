import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SendOtpRequestDto {
  const SendOtpRequestDto({
    required this.email,
  });

  final String email;

  Map<String, dynamic> toJson() => _$SendOtpRequestDtoToJson(this);
}
