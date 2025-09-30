import 'package:actions/actions.dart';

extension ActivityResponseMapper on ActivityResponseDto {
  ActivityResponseModel toEntity() {
    return ActivityResponseModel(
      id: id,
      customActivityId: customActivityId,
      user: user,
      event: event,
      title: title,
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
    );
  }
}
