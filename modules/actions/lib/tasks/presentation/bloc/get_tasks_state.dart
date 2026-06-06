part of 'get_tasks_bloc.dart';

@freezed
abstract class GetTasksState with _$GetTasksState {
  const factory GetTasksState({
    @Default(Statuses.initial) Statuses status,
    TasksListModel? tasks,
    Failure? error,
    // Bumped whenever a complete/delete mutation succeeds, so the host can
    // refetch dependent data (e.g. the week stats bars) without coupling this
    // bloc to the stats cubit.
    @Default(0) int statsDirtyTick,
  }) = _GetTasksState;

  const GetTasksState._();

  bool get isLoading => status == Statuses.loading;
  bool get hasError => status == Statuses.error;
  bool get hasNext => tasks?.hasNext ?? false;
  int get loadedCount => tasks?.results.length ?? 0;
}
