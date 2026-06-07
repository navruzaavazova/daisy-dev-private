import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/errors/failure.dart';

part 'whoop_sync_event.dart';
part 'whoop_sync_state.dart';
part 'whoop_sync_bloc.freezed.dart';

class WhoopSyncBloc extends BaseBloc<WhoopSyncEvent, WhoopSyncState> {
  WhoopSyncBloc({
    required WhoopSyncUseCase syncUseCase,
    required WhoopUnsyncUseCase unsyncUseCase,
    required WhoopDisconnectUseCase disconnectUseCase,
  })  : _syncUseCase = syncUseCase,
        _unsyncUseCase = unsyncUseCase,
        _disconnectUseCase = disconnectUseCase,
        super(WhoopSyncState()) {
    on<SyncWhoopSyncEvent>(_sync);
    on<UnsyncWhoopSyncEvent>(_unsync);
    on<DisconnectWhoopSyncEvent>(_disconnect);
  }
  final WhoopSyncUseCase _syncUseCase;
  final WhoopUnsyncUseCase _unsyncUseCase;
  final WhoopDisconnectUseCase _disconnectUseCase;

  Future<void> _sync(
      SyncWhoopSyncEvent event, Emitter<WhoopSyncState> emit) async {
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
        state.copyWith(status: Statuses.success, whoopDetail: s),
      ),
    );
  }

  Future<void> _unsync(
      UnsyncWhoopSyncEvent event, Emitter<WhoopSyncState> emit) async {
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
        state.copyWith(status: Statuses.success, whoopDetail: s),
      ),
    );
  }

  Future<void> _disconnect(
      DisconnectWhoopSyncEvent event, Emitter<WhoopSyncState> emit) async {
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
