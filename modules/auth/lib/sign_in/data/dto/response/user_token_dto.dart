import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_token_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class UserTokenDto {
  const UserTokenDto({
    required this.access,
    required this.refresh,
  });
  factory UserTokenDto.fromJson(Map<String, dynamic> json) =>
      _$UserTokenDtoFromJson(json);

  final String access;
  final String refresh;
}
