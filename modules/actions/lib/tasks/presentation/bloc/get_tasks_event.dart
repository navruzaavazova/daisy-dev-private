part of 'get_tasks_bloc.dart';

@immutable
abstract class GetTasksEvent {
  const GetTasksEvent();
}

class FetchTasksEvent extends GetTasksEvent {
  const FetchTasksEvent({
    this.page,
    this.pageSize,
    this.ordering,
    this.search,
    this.status,
    this.subCategory,
    this.isVoiceAdded,
    this.startDateFrom,
    this.startDateTo,
    this.endDateFrom,
    this.endDateTo,
    this.completedDateFrom,
    this.completedDateTo,
  });

  final int? page;
  final int? pageSize;
  final String? ordering;
  final String? search;
  final String? status;
  final int? subCategory;
  final bool? isVoiceAdded;
  final DateTime? startDateFrom;
  final DateTime? startDateTo;
  final DateTime? endDateFrom;
  final DateTime? endDateTo;
  final DateTime? completedDateFrom;
  final DateTime? completedDateTo;
}
