import 'package:actions/actions.dart';

extension GoalsResponseMapper on GoalResponseDto {
  GoalResponseModel toEntity() {
    return GoalResponseModel(
      id: id,
      user: user,
      title: title,
      description: description,
      startTime: startTime,
      endTime: endTime,
      category: category,
      categoryDisplay: categoryDisplay,
      status: status,
      statusDisplay: statusDisplay,
      isVoiceAdded: isVoiceAdded,
      taskCount: taskCount,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
