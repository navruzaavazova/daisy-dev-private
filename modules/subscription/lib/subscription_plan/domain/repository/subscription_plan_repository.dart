import 'package:subscription/subscription.dart';

abstract interface class SubscriptionPlanRepository {
  Future<SubscriptionPlansModel?> getPlans();
}
