import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/repository/tasks_repository.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/submission/flow_submitter.dart';

/// Bridges the engine's collected [TaskData] to `POST /api/v1/tasks/` and
/// returns the same data enriched with the server-assigned id.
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

    final startTime = data.startTime;
    final endTime = data.endTime;

    final DateTime start;
    final DateTime end;
    if (startTime != null && endTime != null) {
      // Timed task: combine the picked wall-clock times with the calendar day
      // as LOCAL instants. The repository serializes with `.toUtc()`, so the
      // user's local time is what lands on the backend/calendar.
      start = DateTime(
        dueDate.year,
        dueDate.month,
        dueDate.day,
        startTime.hour,
        startTime.minute,
      );
      end = DateTime(
        dueDate.year,
        dueDate.month,
        dueDate.day,
        endTime.hour,
        endTime.minute,
      );
    } else {
      // Fallback (e.g. preseeded data that never went through the time step):
      // a whole-day block. Built in UTC so the calendar date survives the
      // repository's `.toUtc()` unchanged (local midnight would shift the day
      // in non-UTC zones — the old "tomorrow becomes today" bug).
      start = DateTime.utc(dueDate.year, dueDate.month, dueDate.day);
      end = DateTime.utc(dueDate.year, dueDate.month, dueDate.day, 23, 59, 59);
    }

    return CreateTaskParams(
      title: title,
      startTime: start,
      endTime: end,
      status: 'not_completed',
      isVoiceAdded: data.source == InputSource.voice,
    );
  }
}
