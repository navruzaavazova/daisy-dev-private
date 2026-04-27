import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class CancelSubscriptionUseCase
    extends UseCase<void, CancelSubscriptionUseCaseParams> {
  const CancelSubscriptionUseCase(
      {required SubscriptionResumeCancelRepository repository})
      : _repository = repository;
  final SubscriptionResumeCancelRepository _repository;
  @override
  FutureOr<void> makeRequest(CancelSubscriptionUseCaseParams params) =>
      _repository.cancelSubscription(params);
}
