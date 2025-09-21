import 'package:common_base/common_base.dart';

class CancelSubscriptionUseCaseParams extends Equatable{

  const CancelSubscriptionUseCaseParams({
    required this.deferredCancellation,
  });
  final bool deferredCancellation;

  @override
  List<Object?> get props => [deferredCancellation];
}
