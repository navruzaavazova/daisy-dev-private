import 'package:json_annotation/json_annotation.dart';

part 'error_dto.g.dart';

@JsonSerializable()
class ErrorDto {
  const ErrorDto(
      {this.error,
      this.password,
      this.confirmPassword,
      this.nonFieldErrors,
      this.email,
      this.firstName,
      this.detail,
      this.newPassword,
      this.event});

  factory ErrorDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorDtoToJson(this);

  @JsonKey(name: 'error')
  final String? error;

  final String? detail;
  final List<String>? event;
  final List<String>? password;
  @JsonKey(name: 'confirm_password')
  final List<String>? confirmPassword;
  @JsonKey(name: 'new_password')
  final List<String>? newPassword;
  @JsonKey(name: 'non_field_errors')
  final List<String>? nonFieldErrors;
  final List<String>? email;
  @JsonKey(name: 'first_name')
  final List<String>? firstName;
}
