import 'package:actions/tasks/data/dto/response/task_dto.dart';
import 'package:actions/tasks/domain/models/task_model.dart';

extension TaskMapper on TaskDto {
  TaskModel toEntity() {
    return TaskModel(
      id: id,
      title: title,
      subCategory: subCategory,
      subCategoryDisplay: subCategoryDisplay,
      categoryDisplay: categoryDisplay,
      startTime: startTime,
      endTime: endTime,
      status: status,
      statusDisplay: statusDisplay,
      isVoiceAdded: isVoiceAdded,
      completedAt: completedAt,
      createdAt: createdAt,
    );
  }
}
