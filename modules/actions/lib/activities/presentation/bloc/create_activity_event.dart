part of 'create_activity_bloc.dart';

@immutable
abstract class CreateActivityEvent {
  const CreateActivityEvent();
}

class SetCreateActivityEvent extends CreateActivityEvent {
  const SetCreateActivityEvent({
    required this.customActivityId,
    required this.subCategory,
    required this.status,
    this.source,
    this.event,
    this.title,
    this.startTime,
    this.endTime,
  });
  final String customActivityId;
  final int? event;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final int subCategory;
  final String status;
  final String? source;
}

class StartDate extends CreateActivityEvent {
  const StartDate({required this.date});
  final DateTime date;
}

class EndDate extends CreateActivityEvent {
  const EndDate({required this.date});
  final DateTime date;
}
