import 'package:subscription/subscription.dart';

class SubscriptionPlansModel {
  const SubscriptionPlansModel({
    required this.pro,
    required this.free,
  });

  final SubscriptionPlanModel pro;
  final SubscriptionPlanModel free;
}
