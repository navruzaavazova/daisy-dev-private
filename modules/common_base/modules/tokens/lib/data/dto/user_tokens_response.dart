import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

part 'user_tokens_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserTokensResponse extends BaseResponse<UserTokensDto> {
  const UserTokensResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory UserTokensResponse.fromJson(Map<String, dynamic> json) =>
      _$UserTokensResponseFromJson(json);
}
