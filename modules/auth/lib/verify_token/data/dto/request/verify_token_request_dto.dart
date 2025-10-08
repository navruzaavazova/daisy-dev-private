import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_token_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class VerifyTokenRequestDto {
  const VerifyTokenRequestDto({
    required this.token,
  });
  final String token;

  Map<String, dynamic> toJson() => _$VerifyTokenRequestDtoToJson(this);
}
