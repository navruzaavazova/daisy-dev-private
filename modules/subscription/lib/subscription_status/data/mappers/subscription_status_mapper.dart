import 'package:subscription/subscription.dart';

extension SubscriptionStatusMapper on SubscriptionStatusDto {
  SubscriptionStatusModel toEntity() {
    return SubscriptionStatusModel(
      stripeCustomerId: stripeCustomerId,
      stripeSubscriptionId: stripeSubscriptionId,
      status: status,
      currentPeriodEnd: currentPeriodEnd,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
