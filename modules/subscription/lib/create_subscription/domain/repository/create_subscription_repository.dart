import 'package:subscription/subscription.dart';

abstract interface class CreateSubscriptionRepository {
  Future<CreateSubscriptionModel> createSubscription(
      CreateSubscriptionUseCaseParams params);

  Future<UserPaymentSecretsModel> getPaymentSecrets();

  Future<String?> platformPayResult(PlatformPayResultUseCaseParams params);
  Future<String?> cardPayResult();
}
