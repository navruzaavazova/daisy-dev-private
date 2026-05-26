part of 'task_detail_cubit.dart';

/// Which sub-view the detail sheet is showing. `deleted`/`updated` are terminal
/// signals the host sheet reacts to (pop / success screen).
enum TaskDetailView { detail, confirmDelete, edit, updated, deleted }

@freezed
abstract class TaskDetailState with _$TaskDetailState {
  const factory TaskDetailState({
    required TaskModel task,
    @Default(TaskDetailView.detail) TaskDetailView view,
    @Default(false) bool submitting,
    Failure? error,
  }) = _TaskDetailState;

  const TaskDetailState._();
}
