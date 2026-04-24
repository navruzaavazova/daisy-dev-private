import 'package:subscription/subscription.dart';

extension CreateSubscriptionMapper on CreateSubscriptionDto {
  CreateSubscriptionModel toEntity() {
    return CreateSubscriptionModel(
      stripeSubscriptionId: stripeSubscriptionId,
      status: status,
      currentPeriodEnd: currentPeriodEnd,
    );
  }
}
