import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

extension SubStatus on SubscriptionStatusModel {
  SubscriptionStatus get subStatus {
    switch (status) {
      case 'active':
        return SubscriptionStatus.active;
      case 'trialing':
        return SubscriptionStatus.trialing;
      default:
        return SubscriptionStatus.inactive;
    }
  }
}

