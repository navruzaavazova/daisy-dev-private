import 'package:subscription/subscription.dart';

extension SubscriptionPlansMapper on List<SubscriptionPlanResponseDto> {
  SubscriptionPlansModel toEntity() {
    final models = map(
      (dto) => SubscriptionPlanModel(
        id: dto.id,
        name: dto.name,
        amount: dto.amount,
        currency: dto.currency,
        interval: dto.interval,
        trialPeriodDays: dto.trialPeriodDays,
        description: dto.description,
      ),
    ).toList();

    final pro = models.firstWhere((m) => m.amount > 0);
    final free = models.firstWhere((m) => m.amount == 0);

    return SubscriptionPlansModel(pro: pro, free: free);
  }
}
