class EventResponseModel {
  const EventResponseModel({
    required this.id,
    required this.user,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.durationSeconds,
    required this.durationMinutes,
    required this.durationHours,
    required this.category,
    required this.categoryDisplay,
    required this.subCategory,
    required this.subCategoryDisplay,
    required this.status,
    required this.statusDisplay,
    required this.source,
    required this.sourceDisplay,
    required this.isVoiceAdded,
    required this.isSyncedWithGoogleCalendar,
    required this.createdAt,
    required this.updatedAt,
    required this.hasActivity,
    this.activityId,
    this.customEventId,
    this.task,
    this.isSyncedWithAppleCalendar,
    this.relatedPeople,
    this.relatedPeopleDetails,
    this.completedAt,
  });
  final int id;
  final String? customEventId;
  final int user;
  final int? task;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String duration;
  final int durationSeconds;
  final double durationMinutes;
  final double durationHours;
  final int category;
  final String categoryDisplay;
  final int subCategory;
  final String subCategoryDisplay;
  final String status;
  final String statusDisplay;
  final String source;
  final String sourceDisplay;
  final bool hasActivity;
  final int? activityId;
  final bool isVoiceAdded;
  final bool isSyncedWithGoogleCalendar;
  final bool? isSyncedWithAppleCalendar;
  final List<int>? relatedPeople;
  final List<dynamic>? relatedPeopleDetails;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
}
