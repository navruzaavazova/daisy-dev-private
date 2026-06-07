import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'garmin_sync_event.dart';
part 'garmin_sync_state.dart';
part 'garmin_sync_bloc.freezed.dart';

class GarminSyncBloc extends BaseBloc<GarminSyncEvent, GarminSyncState> {
  final GarminSyncUseCase _syncUseCase;
  final GarminUnsyncUseCase _unsyncUseCase;
  final GarminDisconnectUseCase _disconnectUseCase;

  GarminSyncBloc(
      {required GarminSyncUseCase syncUseCase,
      required GarminUnsyncUseCase unsyncUseCase,
      required GarminDisconnectUseCase disconnectUseCase})
      : _syncUseCase = syncUseCase,
        _unsyncUseCase = unsyncUseCase,
        _disconnectUseCase = disconnectUseCase,
        super(GarminSyncState()) {
    on<SyncGarminSyncEvent>(_sync);
    on<UnsyncGarminSyncEvent>(_unsync);
    on<DisconnectGarminSyncEvent>(_disconnect);
  }

  Future<void> _sync(
      SyncGarminSyncEvent event, Emitter<GarminSyncState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _syncUseCase(NoParams());
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, status: Statuses.error),
      ),
      onSuccess: (s) => emit(
        state.copyWith(status: Statuses.success, url: s),
      ),
    );
  }

  Future<void> _unsync(
      UnsyncGarminSyncEvent event, Emitter<GarminSyncState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _unsyncUseCase(NoParams());
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, status: Statuses.error),
      ),
      onSuccess: (s) => emit(
        state.copyWith(status: Statuses.success, url: s),
      ),
    );
  }

  Future<void> _disconnect(
      DisconnectGarminSyncEvent event, Emitter<GarminSyncState> emit) async {
    emit(
      state.copyWith(
        disconnectStatus: Statuses.loading,
      ),
    );

    final result = await _disconnectUseCase(NoParams());
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, disconnectStatus: Statuses.error),
      ),
      onSuccess: (_) => emit(
        state.copyWith(disconnectStatus: Statuses.success),
      ),
    );
  }
}
