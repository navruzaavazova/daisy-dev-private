import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/use_case/delete_task_use_case.dart';
import 'package:actions/tasks/domain/use_case/get_tasks_use_case.dart';
import 'package:actions/tasks/domain/use_case/update_task_use_case.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_tasks_event.dart';
part 'get_tasks_state.dart';
part 'get_tasks_bloc.freezed.dart';

class GetTasksBloc extends BaseBloc<GetTasksEvent, GetTasksState> {
  GetTasksBloc({
    required GetTasksUseCase getTasksUseCase,
    required UpdateTaskUseCase updateTaskUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
  })  : _getTasksUseCase = getTasksUseCase,
        _updateTaskUseCase = updateTaskUseCase,
        _deleteTaskUseCase = deleteTaskUseCase,
        super(const GetTasksState()) {
    on<FetchTasksEvent>(_onFetch);
    on<CompleteTaskEvent>(_onComplete);
    on<DeleteTaskEvent>(_onDelete);
  }

  final GetTasksUseCase _getTasksUseCase;
  final UpdateTaskUseCase _updateTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;

  /// Ids with a complete/delete request in flight — blocks duplicate swipes.
  final Set<int> _mutating = {};

  Future<void> _onFetch(
    FetchTasksEvent event,
    Emitter<GetTasksState> emit,
  ) async {
    final isFirstPage = event.page == null || event.page == 1;

    // Don't kick the spinner for pagination — keep the existing list visible.
    if (isFirstPage) {
      emit(state.copyWith(status: Statuses.loading));
    } else {
      emit(state.copyWith(status: Statuses.loading));
    }

    final result = await _getTasksUseCase(
      TasksQueryModel(
        page: event.page,
        pageSize: event.pageSize,
        ordering: event.ordering,
        search: event.search,
        status: event.status,
        subCategory: event.subCategory,
        isVoiceAdded: event.isVoiceAdded,
        startDateFrom: event.startDateFrom,
        startDateTo: event.startDateTo,
        endDateFrom: event.endDateFrom,
        endDateTo: event.endDateTo,
        completedDateFrom: event.completedDateFrom,
        completedDateTo: event.completedDateTo,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, status: Statuses.error),
      ),
      onSuccess: (s) {
        if (isFirstPage || state.tasks == null) {
          emit(state.copyWith(tasks: s, status: Statuses.success));
        } else {
          final merged = _mergeById(state.tasks?.results, s.results);
          emit(state.copyWith(
            tasks: s.copyWith(results: merged),
            status: Statuses.success,
          ));
        }
      },
    );
  }

  /// Optimistically marks a task completed (struck-through in the UI) and
  /// PATCHes `{status: completed}`. Reverts the tile on failure. On success
  /// bumps [GetTasksState.statsDirtyTick] so the host can refresh the bars.
  Future<void> _onComplete(
    CompleteTaskEvent event,
    Emitter<GetTasksState> emit,
  ) async {
    final list = state.tasks;
    if (list == null || _mutating.contains(event.id)) return;
    final index = list.results.indexWhere((t) => t.id == event.id);
    if (index == -1) return;
    final original = list.results[index];
    if (original.isCompleted) return;

    _mutating.add(event.id);
    final optimistic = original.copyWith(status: 'completed');
    emit(state.copyWith(tasks: _replaceAt(list, index, optimistic)));

    final result = await _updateTaskUseCase(
      PatchTaskParams(id: event.id, status: 'completed'),
    );
    _mutating.remove(event.id);

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          tasks: _replaceById(state.tasks, event.id, original),
          error: f,
        ),
      ),
      onSuccess: (updated) => emit(
        state.copyWith(
          tasks: _replaceById(state.tasks, event.id, updated),
          statsDirtyTick: state.statsDirtyTick + 1,
        ),
      ),
    );
  }

  /// Optimistically removes a task and DELETEs it. Re-inserts at its original
  /// index on failure. Bumps [GetTasksState.statsDirtyTick] on success.
  Future<void> _onDelete(
    DeleteTaskEvent event,
    Emitter<GetTasksState> emit,
  ) async {
    final list = state.tasks;
    if (list == null || _mutating.contains(event.id)) return;
    final index = list.results.indexWhere((t) => t.id == event.id);
    if (index == -1) return;
    final original = list.results[index];

    _mutating.add(event.id);
    final pruned = [...list.results]..removeAt(index);
    emit(state.copyWith(
      tasks: list.copyWith(
        results: pruned,
        count: (list.count - 1).clamp(0, list.count),
      ),
    ));

    final result = await _deleteTaskUseCase(event.id);
    _mutating.remove(event.id);

    result.fold(
      onFailure: (f) {
        final current = state.tasks;
        if (current == null) {
          emit(state.copyWith(error: f));
          return;
        }
        final restored = [...current.results]
          ..insert(index.clamp(0, current.results.length), original);
        emit(state.copyWith(
          tasks: current.copyWith(
            results: restored,
            count: current.count + 1,
          ),
          error: f,
        ));
      },
      onSuccess: (_) =>
          emit(state.copyWith(statsDirtyTick: state.statsDirtyTick + 1)),
    );
  }

  /// Склеивает страницы, отбрасывая задачи, которые в списке уже есть.
  ///
  /// Пагинация идёт по смещению: создание задачи сдвигает все последующие на
  /// одну позицию, и следующая страница возвращает элемент, уже пришедший в
  /// предыдущей. Без этой проверки он показывался дважды — а отметка
  /// «выполнено» искала задачу по первому совпадению id и меняла только одну
  /// копию, поэтому вторая оставалась в списке невыполненной.
  static List<TaskModel> _mergeById(
    List<TaskModel>? existing,
    List<TaskModel> incoming,
  ) {
    final merged = [...?existing];
    final seen = {for (final task in merged) task.id};
    for (final task in incoming) {
      if (seen.add(task.id)) merged.add(task);
    }
    return merged;
  }

  TasksListModel _replaceAt(TasksListModel list, int index, TaskModel task) {
    final next = [...list.results];
    next[index] = task;
    return list.copyWith(results: next);
  }

  /// Обновляет **каждое** вхождение задачи, а не первое найденное.
  ///
  /// Новые дубликаты отсекает [_mergeById], но у пользователя, открывшего
  /// приложение до обновления, они уже лежат в списке. Правка по первому
  /// совпадению оставляла вторую копию в прежнем состоянии — ровно то, что
  /// выглядело как «выполненная задача не исчезает».
  TasksListModel? _replaceById(TasksListModel? list, int id, TaskModel task) {
    if (list == null) return null;
    if (!list.results.any((t) => t.id == id)) return list;
    return list.copyWith(
      results: [
        for (final item in list.results) item.id == id ? task : item,
      ],
    );
  }
}
