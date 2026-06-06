import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/repository/tasks_repository.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/submission/flow_submitter.dart';

/// Bridges the engine's collected [TaskData] to `POST /api/v1/tasks/` and
/// returns the same data enriched with the server-assigned id.
///
/// One-way mapping right now: the flow only collects a date, so a "whole-day
/// task" is sent. When time pickers ship in the flow, refine [_buildParams]
/// — nothing else here needs to change.
class TaskFlowSubmitter implements FlowSubmitter<TaskData> {
  const TaskFlowSubmitter({required TasksRepository repository})
      : _repository = repository;

  final TasksRepository _repository;

  @override
  Future<TaskData> submit(TaskData data) async {
    final created = await _repository.createTask(_buildParams(data));
    return data.copyWith(id: created.id);
  }

  CreateTaskParams _buildParams(TaskData data) {
    final title = data.title;
    final dueDate = data.dueDate;
    if (title == null || dueDate == null) {
      // Engine guarantees both are set before terminal state. If we hit this,
      // somebody bypassed the flow — surface loudly rather than POST garbage.
      throw StateError(
        'TaskFlowSubmitter received incomplete data: title=$title, dueDate=$dueDate',
      );
    }

    // TODO(rahim): refine when the flow adds time pickers. Today is a
    // whole-day task spanning 00:00:00 → 23:59:59 on the picked calendar date.
    // Build the boundary in UTC so the date survives the repository's
    // `.toUtc()` serialization unchanged. Using local time here shifts the
    // calendar date by a day in any non-UTC zone (e.g. UTC+4 midnight maps to
    // the previous day in UTC) — that was the "tomorrow becomes today" bug.
    final start = DateTime.utc(dueDate.year, dueDate.month, dueDate.day);
    final end = DateTime.utc(
      dueDate.year,
      dueDate.month,
      dueDate.day,
      23,
      59,
      59,
    );

    return CreateTaskParams(
      title: title,
      startTime: start,
      endTime: end,
      status: 'not_completed',
      isVoiceAdded: data.source == InputSource.voice,
    );
  }
}
