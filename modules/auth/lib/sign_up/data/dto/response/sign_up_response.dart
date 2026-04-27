import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'sign_up_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SignUpResponse extends BaseResponse<SignUpDto> {
  SignUpResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) =>
      _$SignUpResponseFromJson(json);
}
