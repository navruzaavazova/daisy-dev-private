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
      // TODO(backend): swap to `dueDate` once `/api/v1/tasks/` exposes a real
      // due-date column. This is the ONLY line that knows the two concepts are
      // currently the same field — see [TaskModel.dueDate].
      dueDate: endTime,
      isAllDay: _isAllDay(startTime, endTime),
      status: status,
      statusDisplay: statusDisplay,
      isVoiceAdded: isVoiceAdded,
      completedAt: completedAt,
      createdAt: createdAt,
    );
  }

  /// A task created without times is stored as midnight → 23:59:59 of its day
  /// (see `TaskFlowSubmitter`). Only the *span* survives serialization intact —
  /// the wall-clock endpoints shift with the timezone the row is read in — so
  /// a whole-day span is the signal, not the hour of either endpoint.
  static bool _isAllDay(DateTime? start, DateTime? end) {
    if (start == null || end == null) return false;
    const wholeDay = Duration(hours: 23, minutes: 59);
    return end.difference(start) >= wholeDay;
  }
}
