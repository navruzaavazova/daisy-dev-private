import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_apple_events_event.dart';
part 'get_apple_events_state.dart';
part 'get_apple_events_bloc.freezed.dart';

class GetAppleEventsBloc
    extends BaseBloc<GetAppleEventsEvent, GetAppleEventsState> {
  GetAppleEventsBloc({
    required GetEventsUseCase getEventsUseCase,
  })  : _getEventsUseCase = getEventsUseCase,
        super(GetAppleEventsState()) {
    on<SetGetAppleEventsEvent>(
      _getEvents,
    );
  }

  final GetEventsUseCase _getEventsUseCase;

  Future<void> _getEvents(
      SetGetAppleEventsEvent event, Emitter<GetAppleEventsState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _getEventsUseCase(
      GetEventsUseCaseParams(
        calendarId: event.calendarId,
        from: event.from,
        to: event.to,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          status: Statuses.error,
          error: f,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          events: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
