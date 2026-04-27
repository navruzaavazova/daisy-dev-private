import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class UserPaymentSecretsUseCase
    extends UseCase<UserPaymentSecretsModel?, NoParams> {
  const UserPaymentSecretsUseCase({
    required CreateSubscriptionRepository repository,
  }) : _repository = repository;

  final CreateSubscriptionRepository _repository;
  @override
  Future<UserPaymentSecretsModel?> makeRequest(NoParams params) =>
      _repository.getPaymentSecrets();
}
