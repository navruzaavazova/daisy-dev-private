import 'package:subscription/subscription.dart';

abstract interface class SubscriptionResumeCancelRepository {
  Future<void> cancelSubscription(CancelSubscriptionUseCaseParams params);

  Future<ResumeSubscriptionModel> resumeSubscription();
}
