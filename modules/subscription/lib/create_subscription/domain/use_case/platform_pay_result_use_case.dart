import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class PlatformPayResultUseCase extends UseCase<String?, PlatformPayResultUseCaseParams> {
  const PlatformPayResultUseCase({
    required CreateSubscriptionRepository repository,
  }) : _repository = repository;

  final CreateSubscriptionRepository _repository;
  @override
  Future<String?> makeRequest(PlatformPayResultUseCaseParams params) =>
      _repository.platformPayResult(
        params,
      );
}
