import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class PlatformPayResultUseCase extends UseCase<String?, Map<String, dynamic>> {
  const PlatformPayResultUseCase({
    required CreateSubscriptionRepository repository,
  }) : _repository = repository;

  final CreateSubscriptionRepository _repository;
  @override
  Future<String?> makeRequest(Map<String, dynamic> params) =>
      _repository.platformPayResult(
        params,
      );
}
