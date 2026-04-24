import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'reset_password_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ResetPasswordResponse extends BaseResponse<ResetPasswordDto> {
  ResetPasswordResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordResponseFromJson(json);
}
