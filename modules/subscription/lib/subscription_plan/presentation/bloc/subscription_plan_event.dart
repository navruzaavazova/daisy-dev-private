part of 'subscription_plan_bloc.dart';

@immutable
abstract class SubscriptionPlanEvent {
  const SubscriptionPlanEvent();
}

class SetSubscriptionPlanEvent extends SubscriptionPlanEvent {
  const SetSubscriptionPlanEvent();
}
