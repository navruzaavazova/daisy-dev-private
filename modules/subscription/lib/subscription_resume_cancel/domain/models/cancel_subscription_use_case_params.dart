import 'package:common_base/common_base.dart';

class CancelSubscriptionUseCaseParams extends Equatable{
  final bool deferredCancellation;

  const CancelSubscriptionUseCaseParams({
    required this.deferredCancellation,
  });

  @override
  List<Object?> get props => [deferredCancellation];
}
