import 'package:subscription/subscription.dart';

extension UserPaymentSecretsMapper on UserPaymentSecretsResponseDto {
  UserPaymentSecretsModel toEntity() {
    return UserPaymentSecretsModel(
      publishableKey: publishableKey,
      customerId: customerId,
      customerEphemeralKeySecret: customerEphemeralKeySecret,
      setupIntentClientSecret: setupIntentClientSecret,
      merchantCountryCode: merchantCountryCode,
    );
  }
}
