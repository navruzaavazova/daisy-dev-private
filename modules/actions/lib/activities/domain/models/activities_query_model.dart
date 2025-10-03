class ActivitiesQueryModel {
  const ActivitiesQueryModel({
    this.category,
    this.endDateFrom,
    this.endToDate,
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
  final int? category;
  final DateTime? endDateFrom;
  final DateTime? endToDate;
  final bool? isVoiceAdded;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? q;
  final String? source;
  final DateTime? startDateFrom;
  final DateTime? startDateTo;
  final String? status;
  final String? subCategory;
  final int? taskId;
}