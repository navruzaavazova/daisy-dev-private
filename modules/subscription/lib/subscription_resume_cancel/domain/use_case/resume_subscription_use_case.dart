import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:subscription/subscription.dart';

class ResumeSubscriptionUseCase
    extends UseCase<ResumeSubscriptionModel, NoParams> {

  const ResumeSubscriptionUseCase(
      {required SubscriptionResumeCancelRepository repository})
      : _repository = repository;
  final SubscriptionResumeCancelRepository _repository;
  @override
  FutureOr<ResumeSubscriptionModel> makeRequest(NoParams params) async {
    return _repository.resumeSubscription();
  }
}
