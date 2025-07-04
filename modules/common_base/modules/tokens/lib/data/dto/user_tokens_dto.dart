import 'package:json_annotation/json_annotation.dart';

part 'user_tokens_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class UserTokensDto {
  const UserTokensDto({
    required this.access,
    required this.refresh,
  });

  factory UserTokensDto.fromJson(Map<String, dynamic> json) =>
      _$UserTokensDtoFromJson(json);

  final String access;
  final String refresh;
}
