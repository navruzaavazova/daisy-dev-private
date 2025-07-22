import 'package:freezed_annotation/freezed_annotation.dart';

part 'social_auth_user_token_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SocialAuthUserTokenResponseDto {
  const SocialAuthUserTokenResponseDto({
    required this.access,
    required this.refresh,
  });
  factory SocialAuthUserTokenResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SocialAuthUserTokenResponseDtoFromJson(json);

  final String access;
  final String refresh;
}
