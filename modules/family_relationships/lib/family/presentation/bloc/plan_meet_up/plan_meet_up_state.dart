part of 'plan_meet_up_bloc.dart';

@freezed
abstract class PlanMeetUpState with _$PlanMeetUpState {
  const factory PlanMeetUpState({
    @Default(Statuses.initial) Statuses status,
    PlanMeetUpParams? params,
    Failure? error,
  }) = _PlanMeetUpState;

  const PlanMeetUpState._();

  bool get isSubmitting => status == Statuses.loading;
}
