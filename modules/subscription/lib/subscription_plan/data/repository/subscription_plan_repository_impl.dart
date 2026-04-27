import 'package:subscription/subscription.dart';

class SubscriptionPlanRepositoryImpl implements SubscriptionPlanRepository {
  const SubscriptionPlanRepositoryImpl(
      {required SubscriptionPlanRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;
  final SubscriptionPlanRemoteDataSource _remoteDataSource;
  @override
  Future<SubscriptionPlansModel?> getPlans() async {
    final result = await _remoteDataSource.plans();
    if (result == null) {
      throw Exception('No data found');
    }
    final models = result
        .map((dto) => SubscriptionPlanModel(
              id: dto.id,
              name: dto.name,
              amount: dto.amount,
              currency: dto.currency,
              interval: dto.interval,
              trialPeriodDays: dto.trialPeriodDays,
              description: dto.description,
            ))
        .toList();

    final pro = models.firstWhere((m) => m.amount > 0);
    final free = models.firstWhere((m) => m.amount == 0);

    return SubscriptionPlansModel(pro: pro, free: free);
  }
}
