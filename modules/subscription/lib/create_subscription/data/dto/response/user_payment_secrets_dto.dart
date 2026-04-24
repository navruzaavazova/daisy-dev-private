import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_payment_secrets_dto.g.dart';

@JsonSerializable()
class UserPaymentSecretsDto {
  const UserPaymentSecretsDto({
    required this.publishableKey,
    required this.customerId,
    required this.customerEphemeralKeySecret,
    required this.setupIntentClientSecret,
    required this.merchantCountryCode,
  });
  factory UserPaymentSecretsDto.fromJson(Map<String, dynamic> json) => _$UserPaymentSecretsDtoFromJson(json);

  final String publishableKey;
  final String customerId;
  final String customerEphemeralKeySecret;
  final String setupIntentClientSecret;
  final String merchantCountryCode;
}
