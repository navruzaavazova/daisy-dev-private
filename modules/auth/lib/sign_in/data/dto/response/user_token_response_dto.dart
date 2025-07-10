import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_token_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class UserTokenResponseDto {
  const UserTokenResponseDto({
    required this.access,
    required this.refresh,
  });
  factory UserTokenResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UserTokenResponseDtoFromJson(json);

  final String access;
  final String refresh;
}
