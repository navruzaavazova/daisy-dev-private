class EventQueryUseCaseParams {
  EventQueryUseCaseParams({
    this.category,
    this.completedDateFrom,
    this.completedDateTo,
    this.endDateFrom,
    this.endDateTo,
    this.isSyncedWithGoogleCalendar,
    this.isSyncedWithAppleCalendar,
    this.isVoiceAdded,
    this.ordering,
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

 factory EventQueryUseCaseParams.fromUrl(String url) {
  final uri = Uri.parse(url);
  final qp = uri.queryParameters;

  return EventQueryUseCaseParams(
    category: qp['category'],
    ordering: qp['ordering'],
    page: int.tryParse(qp['page'] ?? ''),
    pageSize: int.tryParse(qp['page_size'] ?? ''),
    q: qp['q'],
    source: qp['source'],
    status: qp['status'],
    subCategory: qp['sub_category'],
    taskId: int.tryParse(qp['task_id'] ?? ''),
  );
}


  final String? category;
  final String? completedDateFrom;
  final String? completedDateTo;
  final String? endDateFrom;
  final String? endDateTo;
  final bool? isSyncedWithGoogleCalendar;
  final bool? isSyncedWithAppleCalendar;
  final bool? isVoiceAdded;
  final String? ordering;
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