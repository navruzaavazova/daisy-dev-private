import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SignUpRequestDto {
  const SignUpRequestDto({
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.gender,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  final String firstName;
  final String lastName;
  final int age;
  final String gender;
  final String email;
  final String password;
  final String confirmPassword;

  Map<String, dynamic> toJson() => _$SignUpRequestDtoToJson(this);
}
