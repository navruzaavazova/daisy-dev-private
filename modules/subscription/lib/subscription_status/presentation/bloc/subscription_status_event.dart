part of 'subscription_status_bloc.dart';

@immutable
abstract class SubscriptionStatusEvent {
  const SubscriptionStatusEvent();
}

class SetSubscriptionStatusEvent extends SubscriptionStatusEvent {
  const SetSubscriptionStatusEvent();
}
