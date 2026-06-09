part of 'whoop_sync_bloc.dart';

@freezed
abstract class WhoopSyncState with _$WhoopSyncState {
  const factory WhoopSyncState({
    Failure? error,
    WhoopModel? whoopDetail,
    @Default(Statuses.initial) Statuses status,
    @Default(Statuses.initial) Statuses disconnectStatus,
  }) = _WhoopSyncState;
  const WhoopSyncState._();
}
