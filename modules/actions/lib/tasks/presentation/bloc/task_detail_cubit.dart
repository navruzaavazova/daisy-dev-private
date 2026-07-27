import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/use_case/delete_task_use_case.dart';
import 'package:actions/tasks/domain/use_case/update_task_use_case.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'task_detail_state.dart';
part 'task_detail_cubit.freezed.dart';

/// Drives the task-detail modal: which sub-view is showing (detail / confirm
/// delete / edit / updated), whether a mutation is in flight, and the last
/// error. Terminal results (`deleted`, `updated`) are surfaced as views so the
/// hosting sheet can react (pop, or show the success screen). Pure logic — no
/// strings or widgets — so it stays UI-framework-agnostic and testable.
class TaskDetailCubit extends Cubit<TaskDetailState> {
  TaskDetailCubit({
    required TaskModel task,
    required UpdateTaskUseCase updateTask,
    required DeleteTaskUseCase deleteTask,
  })  : _updateTask = updateTask,
        _deleteTask = deleteTask,
        super(TaskDetailState(task: task));

  final UpdateTaskUseCase _updateTask;
  final DeleteTaskUseCase _deleteTask;

  void showDetail() =>
      emit(state.copyWith(view: TaskDetailView.detail, error: null));

  void showEdit() =>
      emit(state.copyWith(view: TaskDetailView.edit, error: null));

  void showConfirmDelete() =>
      emit(state.copyWith(view: TaskDetailView.confirmDelete, error: null));

  Future<void> confirmDelete() async {
    if (state.submitting) return;
    emit(state.copyWith(submitting: true, error: null));
    final result = await _deleteTask(state.task.id);
    result.fold(
      onFailure: (f) => emit(state.copyWith(submitting: false, error: f)),
      onSuccess: (_) =>
          emit(state.copyWith(submitting: false, view: TaskDetailView.deleted)),
    );
  }

  Future<void> submitUpdate(
    String title, {
    DateTime? startTime,
    DateTime? endTime,
    String? status,
  }) async {
    final trimmed = title.trim();
    if (state.submitting || trimmed.isEmpty) return;
    emit(state.copyWith(submitting: true, error: null));
    final result = await _updateTask(
      PatchTaskParams(
        id: state.task.id,
        title: trimmed,
        startTime: startTime,
        endTime: endTime,
        status: status,
      ),
    );
    result.fold(
      onFailure: (f) => emit(state.copyWith(submitting: false, error: f)),
      onSuccess: (updated) => emit(
        state.copyWith(
          submitting: false,
          task: updated,
          view: TaskDetailView.updated,
        ),
      ),
    );
  }
}
