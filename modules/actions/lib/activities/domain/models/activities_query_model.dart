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
  final String? category;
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

  Map<String, dynamic> toMap() {
    return {
      if (category != null) 'category': category,
      if (endDateFrom != null) 'end_date_from': endDateFrom!.toIso8601String(),
      if (endToDate != null) 'end_date_to': endToDate!.toIso8601String(),
      if (isVoiceAdded != null) 'is_voice_added': isVoiceAdded.toString(),
      if (ordering != null) 'ordering': ordering,
      if (page != null) 'page': page.toString(),
      if (pageSize != null) 'page_size': pageSize.toString(),
      if (q != null) 'q': q,
      if (source != null) 'source': source,
      if (startDateFrom != null)
        'start_date_from': startDateFrom!.toIso8601String(),
      if (startDateTo != null) 'start_date_to': startDateTo!.toIso8601String(),
      if (status != null) 'status': status,
      if (subCategory != null) 'sub_category': subCategory,
      if (taskId != null) 'task_id': taskId.toString(),
    };
  }
}