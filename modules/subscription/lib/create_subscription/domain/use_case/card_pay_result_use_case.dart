import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class CardPayResultUseCase extends UseCase<String?, NoParams> {
  const CardPayResultUseCase({
    required CreateSubscriptionRepository repository,
  }) : _repository = repository;

  final CreateSubscriptionRepository _repository;
  @override
  Future<String?> makeRequest(NoParams params) => _repository.cardPayResult();
}
