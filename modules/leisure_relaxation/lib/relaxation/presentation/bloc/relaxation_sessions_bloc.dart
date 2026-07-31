import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_sessions_event.dart';
part 'relaxation_sessions_state.dart';
part 'relaxation_sessions_bloc.freezed.dart';

/// Пагинированная история сессий отдыха.
class RelaxationSessionsBloc extends BaseBloc<RelaxationSessionsEvent, RelaxationSessionsState> {
  RelaxationSessionsBloc({
    required GetRelaxationSessionsUseCase getSessionsUseCase,
  })  : _getSessionsUseCase = getSessionsUseCase,
        super(const RelaxationSessionsState()) {
    on<FetchRelaxationSessionsEvent>(_fetch);
  }

  final GetRelaxationSessionsUseCase _getSessionsUseCase;

  Future<void> _fetch(
    FetchRelaxationSessionsEvent event,
    Emitter<RelaxationSessionsState> emit,
  ) async {
    final isFirstPage = event.page == null || event.page == 1;

    // Догрузка страницы не должна показывать полноэкранный лоадер поверх
    // уже отрисованного списка.
    if (isFirstPage) {
      emit(
        state.copyWith(
          status: Statuses.loading,
          kind: event.kind,
        ),
      );
    }

    final result = await _getSessionsUseCase(
      RelaxationSessionsQueryModel(
        kind: event.kind,
        page: event.page,
        pageSize: event.pageSize,
        dateFrom: event.dateFrom,
        dateTo: event.dateTo,
        search: event.search,
        ordering: event.ordering,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        if (isFirstPage || state.sessions == null) {
          emit(
            state.copyWith(
              sessions: s,
              status: Statuses.success,
            ),
          );
          return;
        }

        final merged = [
          ...?state.sessions?.results,
          ...s.results,
        ];

        emit(
          state.copyWith(
            sessions: s.copyWith(results: merged),
            status: Statuses.success,
          ),
        );
      },
    );
  }
}
