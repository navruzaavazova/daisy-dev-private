import 'package:freezed_annotation/freezed_annotation.dart';

part 'google_auth_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoogleAuthRequestDto {
  const GoogleAuthRequestDto({
    required this.idToken,
  });

  final String idToken;

  Map<String, dynamic> toJson() => _$GoogleAuthRequestDtoToJson(this);
}
