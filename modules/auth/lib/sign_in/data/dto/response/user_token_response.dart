import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'user_token_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserTokenResponse extends BaseResponse<UserTokenDto> {
  UserTokenResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory UserTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$UserTokenResponseFromJson(json);
}
