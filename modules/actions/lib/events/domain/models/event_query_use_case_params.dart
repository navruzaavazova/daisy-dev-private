class EventQueryUseCaseParams {
  const EventQueryUseCaseParams({
    this.category,
    this.completedDateFrom,
    this.completedDateTo,
    this.endDateFrom,
    this.endDateTo,
    this.isSyncedWithGoogleCalendar,
    this.isVoiceAdded,
    this.ordering = '-created_at',
    this.page,
    this.pageSize,
    this.q,
    this.source,
    this.startDateFrom,
    this.startDateTo,
    this.status,
    this.subCategory,
    this.taskId,
  });

  final String? category;
  final String? completedDateFrom;
  final String? completedDateTo;
  final String? endDateFrom;
  final String? endDateTo;
  final bool? isSyncedWithGoogleCalendar;
  final bool? isVoiceAdded;
  final String ordering;
  final int? page;
  final int? pageSize;
  final String? q;
  final String? source;
  final String? startDateFrom;
  final String? startDateTo;
  final String? status;
  final String? subCategory;
  final int? taskId;
}