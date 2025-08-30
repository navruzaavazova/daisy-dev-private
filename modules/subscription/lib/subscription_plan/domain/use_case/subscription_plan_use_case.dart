import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class SubscriptionPlanUseCase
    extends UseCase<SubscriptionPlansModel, NoParams> {
  final SubscriptionPlanRepository _repository;

  const SubscriptionPlanUseCase({required SubscriptionPlanRepository repository}) : _repository = repository;
  @override
  FutureOr<SubscriptionPlansModel> makeRequest(NoParams params) =>
      _repository.getPlans();
}
