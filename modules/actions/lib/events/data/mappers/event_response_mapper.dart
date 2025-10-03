import 'package:actions/actions.dart';

extension EventResponseMapper on EventResponseDto {
  EventResponseModel onEntity() {
    return EventResponseModel(
      id: id,
      user: user,
      title: title,
      description: description,
      startTime: startTime,
      endTime: endTime,
      duration: duration,
      durationSeconds: durationSeconds,
      durationMinutes: durationMinutes,
      durationHours: durationHours,
      category: category,
      categoryDisplay: categoryDisplay,
      subCategory: subCategory,
      subCategoryDisplay: subCategoryDisplay,
      status: status,
      statusDisplay: statusDisplay,
      source: source,
      sourceDisplay: sourceDisplay,
      hasActivity: hasActivity,
      activityId: activityId,
      isVoiceAdded: isVoiceAdded,
      isSyncedWithGoogleCalendar: isSyncedWithGoogleCalendar,
      isSyncedWithAppleCalendar: isSyncedWithAppleCalendar,
      createdAt: createdAt,
      updatedAt: updatedAt,
      customEventId: customEventId,
      task: task,
      relatedPeople: relatedPeople,
      relatedPeopleDetails: relatedPeopleDetails,
      completedAt: completedAt,
    );
  }
}
