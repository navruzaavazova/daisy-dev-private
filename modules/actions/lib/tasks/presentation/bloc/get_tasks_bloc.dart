import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/use_case/get_tasks_use_case.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_tasks_event.dart';
part 'get_tasks_state.dart';
part 'get_tasks_bloc.freezed.dart';

class GetTasksBloc extends BaseBloc<GetTasksEvent, GetTasksState> {
  GetTasksBloc({required GetTasksUseCase getTasksUseCase})
      : _getTasksUseCase = getTasksUseCase,
        super(const GetTasksState()) {
    on<FetchTasksEvent>(_onFetch);
  }

  final GetTasksUseCase _getTasksUseCase;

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
          final merged = [
            ...?state.tasks?.results,
            ...s.results,
          ];
          emit(state.copyWith(
            tasks: s.copyWith(results: merged),
            status: Statuses.success,
          ));
        }
      },
    );
  }
}
