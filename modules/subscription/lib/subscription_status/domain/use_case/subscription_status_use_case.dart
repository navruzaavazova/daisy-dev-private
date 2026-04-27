import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusUseCase
    extends UseCase<SubscriptionStatusModel?, NoParams> {
  const SubscriptionStatusUseCase({
    required SubscriptionStatusRepository repository,
  }) : _repository = repository;

  final SubscriptionStatusRepository _repository;
  @override
  Future<SubscriptionStatusModel?> makeRequest(NoParams params) =>
      _repository.getSubscriptionStatus();
}
