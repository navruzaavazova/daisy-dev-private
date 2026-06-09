part of 'plan_meet_up_bloc.dart';

@freezed
abstract class PlanMeetUpState with _$PlanMeetUpState {
  const factory PlanMeetUpState({
    @Default(Statuses.initial) Statuses status,
    PlanMeetUpParams? params,

    /// Id of the event just created (null on update) — used to link the
    /// mirrored device-calendar entry.
    int? createdEventId,
    Failure? error,
  }) = _PlanMeetUpState;

  const PlanMeetUpState._();

  bool get isSubmitting => status == Statuses.loading;
}
