import 'package:subscription/subscription.dart';

abstract interface class SubscriptionStatusRepository {
  Future<SubscriptionStatusModel?> getSubscriptionStatus();
}
