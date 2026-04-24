import 'package:subscription/subscription.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'user_payment_secrets_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserPaymentSecretsResponse extends BaseResponse<UserPaymentSecretsDto> {
  UserPaymentSecretsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory UserPaymentSecretsResponse.fromJson(Map<String, dynamic> json) =>
      _$UserPaymentSecretsResponseFromJson(json);
}
