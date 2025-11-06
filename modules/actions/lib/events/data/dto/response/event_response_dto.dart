import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class EventResponseDto {
  const EventResponseDto({
    this.id,
    this.user,
    this.description,
    this.startTime,
    this.endTime,
    this.duration,
    this.durationSeconds,
    this.durationMinutes,
    this.durationHours,
    this.category,
    this.categoryDisplay,
    this.subCategory,
    this.subCategoryDisplay,
    this.status,
    this.statusDisplay,
    this.source,
    this.sourceDisplay,
    this.isVoiceAdded,
    this.isSyncedWithGoogleCalendar,
    this.isSyncedWithAppleCalendar,
    this.relatedPeople,
    this.relatedPeopleDetails,
    this.customEventId,
    this.task,
    this.title,
    this.hasActivity,
    this.activityId,
    this.completedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory EventResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EventResponseDtoFromJson(json);

  final int? id;
  final String? customEventId;
  final int? user;
  final int? task;
  final String? title;
  final String? description;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? duration;
  final int? durationSeconds;
  final double? durationMinutes;
  final double? durationHours;
  final int? category;
  final String? categoryDisplay;
  final int? subCategory;
  final String? subCategoryDisplay;
  final String? status;
  final String? statusDisplay;
  final String? source;
  final String? sourceDisplay;
  final bool? hasActivity;
  final int? activityId;
  final bool? isVoiceAdded;
  final bool? isSyncedWithGoogleCalendar;
  final bool? isSyncedWithAppleCalendar;
  final List<int>? relatedPeople;
  final List<dynamic>? relatedPeopleDetails;
  final DateTime? completedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
