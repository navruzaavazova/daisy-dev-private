part of 'cancel_subscription_bloc.dart';

@freezed
abstract class CancelSubscriptionState with _$CancelSubscriptionState {
  const factory CancelSubscriptionState({
    Failure? error,
    @Default(Statuses.initial) Statuses status,
  }) = _CancelSubscriptionState;
  const CancelSubscriptionState._();
}
