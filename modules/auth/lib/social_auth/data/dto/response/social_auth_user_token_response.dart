import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'social_auth_user_token_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SocialAuthUserTokenResponse extends BaseResponse<SocialAuthUserTokenDto> {
  SocialAuthUserTokenResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SocialAuthUserTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$SocialAuthUserTokenResponseFromJson(json);
}
