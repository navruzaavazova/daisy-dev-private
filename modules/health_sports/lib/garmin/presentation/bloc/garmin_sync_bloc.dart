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

  GarminSyncBloc(
      {required GarminSyncUseCase syncUseCase,
      required GarminUnsyncUseCase unsyncUseCase})
      : _syncUseCase = syncUseCase,
        _unsyncUseCase = unsyncUseCase,
        super(GarminSyncState()) {
    on<SyncGarminSyncEvent>(_sync);
    on<UnsyncGarminSyncEvent>(_unsync);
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
}
