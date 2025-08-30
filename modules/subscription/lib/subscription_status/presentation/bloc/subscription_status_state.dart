part of 'subscription_status_bloc.dart';

@freezed
abstract class SubscriptionStatusState with _$SubscriptionStatusState {
  const factory SubscriptionStatusState({
    @Default(Statuses.initial) Statuses status,
    SubscriptionStatusModel? subscriptionStatus,
    Failure? error,
  }) = _SubscriptionStatusState;
  const SubscriptionStatusState._();
}
