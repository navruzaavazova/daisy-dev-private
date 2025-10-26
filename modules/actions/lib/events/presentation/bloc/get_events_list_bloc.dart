import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_events_list_event.dart';
part 'get_events_list_state.dart';
part 'get_events_list_bloc.freezed.dart';

class GetEventsListBloc
    extends BaseBloc<GetEventsListEvent, GetEventsListState> {
  GetEventsListBloc({required GetEventsListUseCase getEventsListUseCase})
      : _getEventsListUseCase = getEventsListUseCase,
        super(GetEventsListState()) {
    on<FetchEventsListEvent>(_getEventList);
    on<FetchEventsListWithUpdateEvent>(_getEventListWithUpdate);
  }

  final GetEventsListUseCase _getEventsListUseCase;
  Future<void> _getEventList(
    FetchEventsListEvent event,
    Emitter<GetEventsListState> emit,
  ) async {
    if (event.page == 1 || event.page == null) {
      emit(
        state.copyWith(status: Statuses.loading),
      );
    }

    final result = await _getEventsListUseCase(
      EventQueryUseCaseParams(
        isSyncedWithAppleCalendar: event.isSyncWithAppleCalendar,
        category: event.category,
        q: event.q,
        pageSize: event.pageSize,
        page: event.page,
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
        if (event.page == 1 || state.eventsList == null) {
          emit(
            state.copyWith(
              eventsList: s,
              status: Statuses.success,
            ),
          );
        } else {
          final previousResults = state.eventsList?.results ?? [];
          final newResults = s.results;

          final mergedResults = [
            ...previousResults,
            ...newResults,
          ];

          final updatedList = s.copyWith(results: mergedResults);

          emit(
            state.copyWith(
              eventsList: updatedList,
              status: Statuses.success,
            ),
          );
        }
      },
    );
  }

  Future<void> _getEventListWithUpdate(FetchEventsListWithUpdateEvent event,
      Emitter<GetEventsListState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _getEventsListUseCase(
      EventQueryUseCaseParams(
        isSyncedWithAppleCalendar: event.isSyncWithAppleCalendar,
        category: event.category,
        q: event.q,
        pageSize: event.pageSize,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          eventsList: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
