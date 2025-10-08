class EventUseCaseParams {
  const EventUseCaseParams({
    this.customEventId,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.subCategory,
    required this.status,
    required this.source,
    required this.isSyncedWithGoogleCalendar,
    required this.isSyncedWithAppleCalendar,
    this.task,
    this.relatedPeople,
  });
  final String? customEventId;
  final int? task;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int subCategory;
  final String source;
  final String status;
  final bool isSyncedWithGoogleCalendar;
  final bool isSyncedWithAppleCalendar;
  final List<int>? relatedPeople;
}
