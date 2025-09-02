class SubscriptionStatusModel {
  final String? stripeCustomerId;
  final String? stripeSubscriptionId;
  final String? status;
  final DateTime? currentPeriodEnd;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const SubscriptionStatusModel({
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.status,
    this.currentPeriodEnd,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
        'stripe_customer_id': stripeCustomerId,
        'stripe_subscription_id': stripeSubscriptionId,
        'status': status,
        'current_period_end': currentPeriodEnd,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
