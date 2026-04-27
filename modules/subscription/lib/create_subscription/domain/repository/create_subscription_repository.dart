import 'package:subscription/subscription.dart';

abstract interface class CreateSubscriptionRepository {
  Future<CreateSubscriptionModel?> createSubscription(
      CreateSubscriptionUseCaseParams params);

  Future<UserPaymentSecretsModel?> getPaymentSecrets();

  Future<String?> platformPayResult(Map<String, dynamic> params);

  Future<String?> cardPayResult();
}
