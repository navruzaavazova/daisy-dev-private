import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_auth_code_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SendAuthCodeRequestDto {
  const SendAuthCodeRequestDto({
    required this.code,
  });

  final String code;

  Map<String, dynamic> toJson() => _$SendAuthCodeRequestDtoToJson(this);
}
