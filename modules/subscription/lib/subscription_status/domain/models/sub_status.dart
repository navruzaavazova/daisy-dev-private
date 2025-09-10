import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

extension SubStatus on SubscriptionStatusModel {
  SubscriptionStatus get subStatus {
    switch (status) {
      case 'active':
        return SubscriptionStatus.active;
      case 'trialing':
        return SubscriptionStatus.trialing;
      case 'canceled':
        return SubscriptionStatus.canceled;
      default:
        return SubscriptionStatus.inactive;
    }
  }
}
