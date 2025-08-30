part of 'subscription_plan_bloc.dart';

@freezed
abstract class SubscriptionPlanState with _$SubscriptionPlanState {
  const factory SubscriptionPlanState({
    @Default(Statuses.initial) Statuses status,
    SubscriptionPlansModel? plans,
    Failure? error,
  }) = _SubscriptionPlanState;
  const SubscriptionPlanState._();
}
