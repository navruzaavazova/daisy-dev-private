import 'package:actions/actions.dart';

extension ActivityResponseMapper on ActivityDto {
  ActivityResponseModel toEntity() {
    return ActivityResponseModel(
        id: id,
        customActivityId: customActivityId,
        user: user,
        event: event,
        title: title,
        source: source,
        sourceDisplay: sourceDisplay,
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
        isVoiceAdded: isVoiceAdded,
        createdAt: createdAt,
        updatedAt: updatedAt,
        completedAt: completedAt,
        healthRecords: healthRecords?.map((dto) => dto.toEntity()).toList());
  }
}
