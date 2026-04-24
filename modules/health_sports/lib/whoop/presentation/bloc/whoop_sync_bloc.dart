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
  })  : _syncUseCase = syncUseCase,
        _unsyncUseCase = unsyncUseCase,
        super(WhoopSyncState()) {
    on<SyncWhoopSyncEvent>(_sync);
    on<UnsyncWhoopSyncEvent>(_unsync);
  }
  final WhoopSyncUseCase _syncUseCase;
  final WhoopUnsyncUseCase _unsyncUseCase;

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
}
