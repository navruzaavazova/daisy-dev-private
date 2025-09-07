class EventUseCaseParams {
  const EventUseCaseParams({
    required this.customEventId,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.subCategory,
    required this.status,
    required this.isSyncedWithGoogleCalendar,
    this.task,
    this.relatedPeople,
  });
  final String customEventId;
  final int? task;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int subCategory;
  final String status;
  final bool isSyncedWithGoogleCalendar;
  final List<int>? relatedPeople;
}
