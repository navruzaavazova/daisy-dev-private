part of 'resume_subscription_bloc.dart';

@freezed
abstract class ResumeSubscriptionState with _$ResumeSubscriptionState {
  const factory ResumeSubscriptionState({
    Failure? error,
    @Default(Statuses.initial) Statuses status,
    ResumeSubscriptionModel? resumeSubscriptionModel,
  }) = _ResumeSubscriptionState;
  const ResumeSubscriptionState._();
}
