import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SignUpDto {
  const SignUpDto({
    required this.firstName,
    required this.email,
    required this.isActive,
  });
  factory SignUpDto.fromJson(Map<String, dynamic> json) => _$SignUpDtoFromJson(json);

  final String firstName;
  final String email;
  final bool isActive;
}
