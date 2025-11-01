import 'package:subscription/subscription.dart';

extension CreateSubscriptionMapper on CreateSubscriptionResponseDto {
  CreateSubscriptionModel toEntity() {
    return CreateSubscriptionModel(
      stripeSubscriptionId: stripeSubscriptionId,
      status: status,
      currentPeriodEnd: currentPeriodEnd,
    );
  }
}
