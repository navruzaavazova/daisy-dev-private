import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class CreateSubscriptionUseCase
    extends UseCase<CreateSubscriptionModel?, CreateSubscriptionUseCaseParams> {
  const CreateSubscriptionUseCase({
    required CreateSubscriptionRepository repository,
  }) : _repository = repository;

  final CreateSubscriptionRepository _repository;
  @override
  Future<CreateSubscriptionModel?> makeRequest(
          CreateSubscriptionUseCaseParams params) =>
      _repository.createSubscription(params);
}
