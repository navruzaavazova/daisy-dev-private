class UserPaymentSecretsModel {
  const UserPaymentSecretsModel({
    required this.publishableKey,
    required this.customerId,
    required this.customerEphemeralKeySecret,
    required this.setupIntentClientSecret,
    required this.merchantCountryCode,
  });
  final String publishableKey;
  final String customerId;
  final String customerEphemeralKeySecret;
  final String setupIntentClientSecret;
  final String merchantCountryCode;
}
