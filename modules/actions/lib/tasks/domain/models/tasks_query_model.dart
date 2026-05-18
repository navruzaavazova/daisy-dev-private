/// Pure-Dart query envelope for the tasks list endpoint. DateTime inputs are
/// formatted to `YYYY-MM-DD` strings at construction time so the data layer
/// can stay dumb and just `toJson()` straight into query params.
class TasksQueryModel {
  TasksQueryModel({
    DateTime? completedDateFrom,
    DateTime? completedDateTo,
    DateTime? endDateFrom,
    DateTime? endDateTo,
    this.isVoiceAdded,
    this.ordering,
    this.page,
    this.pageSize,
    this.search,
    DateTime? startDateFrom,
    DateTime? startDateTo,
    this.status,
    this.subCategory,
  })  : completedDateFrom = _formatDate(completedDateFrom),
        completedDateTo = _formatDate(completedDateTo),
        endDateFrom = _formatDate(endDateFrom),
        endDateTo = _formatDate(endDateTo),
        startDateFrom = _formatDate(startDateFrom),
        startDateTo = _formatDate(startDateTo);

  final String? completedDateFrom;
  final String? completedDateTo;
  final String? endDateFrom;
  final String? endDateTo;
  final bool? isVoiceAdded;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? search;
  final String? startDateFrom;
  final String? startDateTo;
  final String? status;
  final int? subCategory;

  static String? _formatDate(DateTime? date) {
    if (date == null) return null;
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
