import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_payment_secrets_response_dto.g.dart';

@JsonSerializable(
)
class UserPaymentSecretsResponseDto {
  const UserPaymentSecretsResponseDto({
    required this.publishableKey,
    required this.customerId,
    required this.customerEphemeralKeySecret,
    required this.setupIntentClientSecret,
    required this.merchantCountryCode,
  });
  factory UserPaymentSecretsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$UserPaymentSecretsResponseDtoFromJson(json);

  final String publishableKey;
  final String customerId;
  final String customerEphemeralKeySecret;
  final String setupIntentClientSecret;
  final String merchantCountryCode;
}
