class Subscription {
  final String? stripeCustomerId;
  final String? stripeSubscriptionId;
  final String? status;
  final String? currentPeriodEnd;
  final String? createdAt;
  final String? updatedAt;

  const Subscription({
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.status,
    this.currentPeriodEnd,
    this.createdAt,
    this.updatedAt,
  });
}
