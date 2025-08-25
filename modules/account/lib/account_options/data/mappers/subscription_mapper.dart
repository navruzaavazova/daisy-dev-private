import 'package:account/account.dart';

extension SubscriptionDtoMapper on SubscriptionDto {
  Subscription toDomain() {
    return Subscription(
      stripeCustomerId: stripeCustomerId,
      stripeSubscriptionId: stripeSubscriptionId,
      status: status,
      currentPeriodEnd: currentPeriodEnd,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
