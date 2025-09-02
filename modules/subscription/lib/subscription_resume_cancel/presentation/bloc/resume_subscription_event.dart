part of 'resume_subscription_bloc.dart';

@immutable
abstract class ResumeSubscriptionEvent {
  const ResumeSubscriptionEvent();
}

class SetResumeSubscriptionEvent extends ResumeSubscriptionEvent {
  const SetResumeSubscriptionEvent();
}
