import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'google_calendar_sync_event.dart';
part 'google_calendar_sync_state.dart';
part 'google_calendar_sync_bloc.freezed.dart';

class GoogleCalendarSyncBloc
    extends BaseBloc<GoogleCalendarSyncEvent, GoogleCalendarSyncState> {
  GoogleCalendarSyncBloc({
    required SaveGoogleCalendarUseCase saveCalendarUseCase,
    required GetGoogleCalendarUseCase getGoogleCalendarUseCase,
    required SyncGoogleCalendarUseCase syncGoogleCalendarUseCase,
    required UnsyncGoogleCalendarUseCase unsyncGoogleCalendarUseCase,
  })  : _saveCalendarUseCase = saveCalendarUseCase,
        _getGoogleCalendarUseCase = getGoogleCalendarUseCase,
        _syncGoogleCalendarUseCase = syncGoogleCalendarUseCase,
        _unsyncGoogleCalendarUseCase = unsyncGoogleCalendarUseCase,
        super(GoogleCalendarSyncState()) {
    on<LoadSyncStatusEvent>(_onLoadStatus);
    on<SelectCalendarEvent>(_onSaveCalendar);
    on<SyncCalendarEvent>(_onSyncCalendar);
    on<UnsyncCalendarEvent>(_onUnsyncCalendar);
  }

  final SaveGoogleCalendarUseCase _saveCalendarUseCase;
  final GetGoogleCalendarUseCase _getGoogleCalendarUseCase;
  final SyncGoogleCalendarUseCase _syncGoogleCalendarUseCase;
  final UnsyncGoogleCalendarUseCase _unsyncGoogleCalendarUseCase;

  Future<void> _onLoadStatus(
    LoadSyncStatusEvent event,
    Emitter<GoogleCalendarSyncState> emit,
  ) async {
    final result = await _getGoogleCalendarUseCase(NoParams());

    result.fold(
      onFailure: (e) => emit(
        state.copyWith(
          status: Statuses.error,
        ),
      ),
      onSuccess: (calendarId) => emit(
        state.copyWith(
          calendarId: calendarId,
          syncEnabled: calendarId != null,
        ),
      ),
    );
  }

  Future<void> _onSaveCalendar(
    SelectCalendarEvent event,
    Emitter<GoogleCalendarSyncState> emit,
  ) async {
    final result = await _saveCalendarUseCase(
      event.calendarId,
    );

    result.fold(
      onFailure: (e) => emit(
        state.copyWith(
          status: Statuses.error,
        ),
      ),
      onSuccess: (calendarId) => emit(
        state.copyWith(
        
          syncEnabled: true,
        ),
      ),
    );
  }

  Future<void> _onSyncCalendar(
    SyncCalendarEvent event,
    Emitter<GoogleCalendarSyncState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _syncGoogleCalendarUseCase(NoParams());

    result.fold(onFailure: (e) {
      emit(
        state.copyWith(
          status: Statuses.error,
        ),
      );
    }, onSuccess: (s) {
      emit(
        state.copyWith(
          status: Statuses.success,
        ),
      );
    });
  }

  Future<void> _onUnsyncCalendar(
    UnsyncCalendarEvent event,
    Emitter<GoogleCalendarSyncState> emit,
  ) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _unsyncGoogleCalendarUseCase(NoParams());

    result.fold(onFailure: (e) {
      emit(
        state.copyWith(
          status: Statuses.error,
        ),
      );
    }, onSuccess: (s) {
      emit(
        state.copyWith(
          status: Statuses.success,
          syncEnabled: false,
          calendarId: null,
        ),
      );
    });
  }
}
