import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'google_calendars_event.dart';
part 'google_calendars_state.dart';
part 'google_calendars_bloc.freezed.dart';

class GoogleCalendarsBloc
    extends BaseBloc<GoogleCalendarsEvent, GoogleCalendarsState> {
  GoogleCalendarsBloc(
      {required GetGoogleCalendarsUseCase getGoogleCalendarsUseCase})
      : _getGoogleCalendarsUseCase = getGoogleCalendarsUseCase,
        super(GoogleCalendarsState()) {
    on<SetGoogleCalendarsEvent>(_onLoad);
  }
  final GetGoogleCalendarsUseCase _getGoogleCalendarsUseCase;

  Future<void> _onLoad(
    SetGoogleCalendarsEvent event,
    Emitter<GoogleCalendarsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _getGoogleCalendarsUseCase(NoParams());

    result.fold(
      onFailure: (e) => emit(state.copyWith(status: Statuses.error)),
      onSuccess: (s) {
        emit(
          state.copyWith(
            status: Statuses.success,
            calendars: s,
          ),
        );
      },
    );
  }
}
