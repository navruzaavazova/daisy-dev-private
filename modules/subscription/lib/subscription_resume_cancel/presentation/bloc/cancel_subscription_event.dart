part of 'cancel_subscription_bloc.dart';

@immutable
abstract class CancelSubscriptionEvent {
  const CancelSubscriptionEvent();
}

class SetCancelSubscriptionEvent extends CancelSubscriptionEvent {
  const SetCancelSubscriptionEvent({
    required this.deferredCancellation,
  });
  final bool deferredCancellation;
}
