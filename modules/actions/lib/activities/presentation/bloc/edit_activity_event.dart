part of 'edit_activity_bloc.dart';

@immutable
abstract class EditActivityEvent {
  const EditActivityEvent();
}

class SetEditActivityEvent extends EditActivityEvent {
  const SetEditActivityEvent({
    required this.customActivityId,
    required this.subCategory,
    required this.status,
    required this.activityId,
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
  final ActivityId activityId;
}

class DeleteActivityEvent extends EditActivityEvent {
  const DeleteActivityEvent({
    required this.activityId,
  });
  final ActivityId activityId;
}

class EditStartDate extends EditActivityEvent {
  const EditStartDate({required this.date});
  final DateTime date;
}

class EditEndDate extends EditActivityEvent {
  const EditEndDate({required this.date});
  final DateTime date;
}
