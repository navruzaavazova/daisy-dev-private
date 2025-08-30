class SubscriptionPlanModel {
  const SubscriptionPlanModel({
    required this.id,
    required this.name,
    required this.amount,
    required this.currency,
    required this.interval,
    this.trialPeriodDays,
    required this.description,
  });
  final String id;
  final String name;
  final int amount;
  final String currency;
  final String interval;
  final int? trialPeriodDays;
  final String description;
}
