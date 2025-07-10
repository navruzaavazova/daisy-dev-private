import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SignUpResponseDto {
  const SignUpResponseDto({
    required this.firstName,
    required this.email,
    required this.isActive,
  });
  factory SignUpResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpResponseDtoFromJson(json);

  final String firstName;
  final String email;
  final bool isActive;
}
