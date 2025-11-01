class CreateSubscriptionModel {
  const CreateSubscriptionModel({
    required this.stripeSubscriptionId,
    required this.status,
    required this.currentPeriodEnd,
  });

  final String stripeSubscriptionId;
  final String status;
  final String currentPeriodEnd;
}
