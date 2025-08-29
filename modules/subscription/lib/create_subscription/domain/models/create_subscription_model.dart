class CreateSubscriptionModel {
  const CreateSubscriptionModel({
    required this.stripeCustomerId,
    required this.status,
    required this.currentPeriodEnd,
  });

  final String stripeCustomerId;
  final String status;
  final String currentPeriodEnd;
}
