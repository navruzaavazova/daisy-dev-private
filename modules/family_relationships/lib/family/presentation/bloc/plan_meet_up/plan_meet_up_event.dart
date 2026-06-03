part of 'plan_meet_up_bloc.dart';

@immutable
abstract class PlanMeetUpEvent {
  const PlanMeetUpEvent();
}

class SubmitMeetUpEvent extends PlanMeetUpEvent {
  const SubmitMeetUpEvent(this.params);

  final PlanMeetUpParams params;
}
