class ActivitiesQueryModel {
  ActivitiesQueryModel({
    this.category,
    DateTime? endDateFrom,
    DateTime? endToDate,
    this.isVoiceAdded,
    this.ordering,
    this.page,
    this.pageSize,
    this.q,
    this.source,
    DateTime? startDateFrom,
    DateTime? startDateTo,
    this.status,
    this.subCategory,
    this.taskId,
    this.includeHealthRecords,
  })  : endDateFrom = _formatDate(endDateFrom),
        endToDate = _formatDate(endToDate),
        startDateFrom = _formatDate(startDateFrom),
        startDateTo = _formatDate(startDateTo);

  final int? category;
  final String? endDateFrom;
  final String? endToDate;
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
  final bool? includeHealthRecords;

  static String? _formatDate(DateTime? date) {
    if (date == null) return null;

    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');

    return '$y-$m-$d';
  }
}
