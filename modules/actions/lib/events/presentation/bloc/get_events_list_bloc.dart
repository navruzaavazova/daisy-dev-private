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
    on<FetchNextPageEvent>(_getNextEvents);
    on<FetchPreviousPageEvent>(_getPreviousEvents);
  }

  final GetEventsListUseCase _getEventsListUseCase;

  Future<void> _getEventList(
      FetchEventsListEvent event, Emitter<GetEventsListState> emit) async {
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

  Future<void> _getNextEvents(
      FetchNextPageEvent event, Emitter<GetEventsListState> emit) async {
    final nextUrl = state.eventsList?.next;
    if (nextUrl == null) return;

    final result = await _getEventsListUseCase(
      EventQueryUseCaseParams.fromUrl(nextUrl),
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
          eventsList: state.eventsList?.copyWith(
            results: [...state.eventsList!.results, ...s.results],
            next: s.next,
          ),
          status: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _getPreviousEvents(
      FetchPreviousPageEvent event, Emitter<GetEventsListState> emit) async {
    final prevUrl = state.eventsList?.previous;
    if (prevUrl == null) return;

    final result = await _getEventsListUseCase(
      EventQueryUseCaseParams.fromUrl(prevUrl),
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
          eventsList: state.eventsList?.copyWith(
            results: [...s.results, ...state.eventsList!.results],
            previous: s.previous,
          ),
          status: Statuses.success,
        ),
      ),
    );
  }
}
