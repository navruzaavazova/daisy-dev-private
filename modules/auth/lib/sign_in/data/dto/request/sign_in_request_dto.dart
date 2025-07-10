
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SignInRequestDto {
  const SignInRequestDto({
    required this.email,
    required this.password,

  });

  final String email;
  final String password;

  Map<String, dynamic> toJson() => _$SignInRequestDtoToJson(this);
}
