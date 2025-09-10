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
        q: event.q,
        endDateTo: event.endDateTo,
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
