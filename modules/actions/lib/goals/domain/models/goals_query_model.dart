class GoalsQueryModel {
  const GoalsQueryModel({
    this.category,
    this.endDateFrom,
    this.endDateTo,
    this.isVoiceAdded,
    this.ordering,
    this.q,
    this.startDateFrom,
    this.startDateTo,
    this.status,
  });
  final String? category;
  final String? endDateFrom;
  final String? endDateTo;
  final bool? isVoiceAdded;
  final String? ordering;
  final String? q;
  final String? startDateFrom;
  final String? startDateTo;
  final String? status;

  Map<String, dynamic> toMap() {
    return {
      if (category != null) 'category': category,
      if (endDateFrom != null) 'end_date_from': endDateFrom,
      if (endDateTo != null) 'end_date_to': endDateTo,
      if (isVoiceAdded != null) 'is_voice_added': isVoiceAdded,
      if (ordering != null) 'ordering': ordering,
      if (q != null) 'q': q,
      if (startDateFrom != null) 'start_date_from': startDateFrom,
      if (startDateTo != null) 'start_date_to': startDateTo,
      if (status != null) 'status': status,
    };
  }
}
