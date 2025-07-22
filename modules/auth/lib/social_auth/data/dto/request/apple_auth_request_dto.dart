import 'package:freezed_annotation/freezed_annotation.dart';

part 'apple_auth_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class AppleAuthRequestDto {
  const AppleAuthRequestDto({
    required this.idToken,
    required this.firstName,
  });

  final String idToken;
  final String firstName;

  Map<String, dynamic> toJson() => _$AppleAuthRequestDtoToJson(this);
}
