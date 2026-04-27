import 'package:freezed_annotation/freezed_annotation.dart';

part 'social_auth_user_token_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SocialAuthUserTokenDto {
  const SocialAuthUserTokenDto({
    required this.access,
    required this.refresh,
  });
  factory SocialAuthUserTokenDto.fromJson(Map<String, dynamic> json) => _$SocialAuthUserTokenDtoFromJson(json);

  final String access;
  final String refresh;
}
