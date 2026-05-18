part of 'get_tasks_bloc.dart';

@freezed
abstract class GetTasksState with _$GetTasksState {
  const factory GetTasksState({
    @Default(Statuses.initial) Statuses status,
    TasksListModel? tasks,
    Failure? error,
  }) = _GetTasksState;

  const GetTasksState._();

  bool get isLoading => status == Statuses.loading;
  bool get hasError => status == Statuses.error;
  bool get hasNext => tasks?.hasNext ?? false;
  int get loadedCount => tasks?.results.length ?? 0;
}
