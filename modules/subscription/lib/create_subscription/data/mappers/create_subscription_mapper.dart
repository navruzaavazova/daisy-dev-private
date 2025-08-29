import 'package:subscription/subscription.dart';

extension CreateSubscriptionMapper on CreateSubscriptionResponseDto {
  CreateSubscriptionModel toEntity() {
    return CreateSubscriptionModel(
      stripeCustomerId: stripeCustomerId,
      status: status,
      currentPeriodEnd: currentPeriodEnd,
    );
  }
}
