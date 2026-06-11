import 'dart:async';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_events_list_event.dart';
part 'get_events_list_state.dart';
part 'get_events_list_bloc.freezed.dart';

/// Drops events that are followed by another within [duration]; only the last
/// event of a burst survives. Pure-Dart (no rxdart) — keeps search from
/// spamming the backend while the user is still typing.
StreamTransformer<T, T> _debounceStream<T>(Duration duration) {
  Timer? timer;
  return StreamTransformer<T, T>.fromHandlers(
    handleData: (data, sink) {
      timer?.cancel();
      timer = Timer(duration, () => sink.add(data));
    },
    handleDone: (sink) {
      timer?.cancel();
      sink.close();
    },
  );
}

/// Debounces the event stream, then runs handlers one-at-a-time in order
/// ([asyncExpand]) so the latest query's result is the one that sticks.
EventTransformer<E> _debounce<E>(Duration duration) {
  return (events, mapper) =>
      events.transform(_debounceStream(duration)).asyncExpand(mapper);
}

class GetEventsListBloc
    extends BaseBloc<GetEventsListEvent, GetEventsListState> {
  GetEventsListBloc({required GetEventsListUseCase getEventsListUseCase})
      : _getEventsListUseCase = getEventsListUseCase,
        super(GetEventsListState()) {
    on<FetchEventsListEvent>(_getEventList);
    on<FetchEventsListWithUpdateEvent>(_getEventListWithUpdate);
    // Search is debounced here (not at the call site) so every caller benefits
    // and rapid typing collapses into one request.
    on<SearchEventsListEvent>(
      _searchEvents,
      transformer: _debounce(const Duration(milliseconds: 350)),
    );
  }

  final GetEventsListUseCase _getEventsListUseCase;

  /// Page-1 fetch for a new query [q]. Replaces the list (vs. the paginated
  /// merge in [_getEventList]).
  Future<void> _searchEvents(
    SearchEventsListEvent event,
    Emitter<GetEventsListState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading));

    final result = await _getEventsListUseCase(
      EventQueryUseCaseParams(
        category: event.category,
        q: event.q,
        ordering: event.ordering,
        pageSize: event.pageSize,
        page: 1,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, status: Statuses.error),
      ),
      onSuccess: (s) => emit(
        state.copyWith(eventsList: s, status: Statuses.success),
      ),
    );
  }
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
