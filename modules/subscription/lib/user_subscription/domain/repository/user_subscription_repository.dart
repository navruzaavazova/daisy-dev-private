abstract interface class UserSubscriptionRepository {
  Future<String?> cancelSubscription();
  Future<String?> resumeSubscription();
}
