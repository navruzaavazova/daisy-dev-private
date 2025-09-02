import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class CancelSubscriptionUseCase
    extends UseCase<void, CancelSubscriptionUseCaseParams> {
  final SubscriptionResumeCancelRepository _repository;

  const CancelSubscriptionUseCase(
      {required SubscriptionResumeCancelRepository repository})
      : _repository = repository;
  @override
  FutureOr<void> makeRequest(CancelSubscriptionUseCaseParams params) => _repository.cancelSubscription(params);

}
