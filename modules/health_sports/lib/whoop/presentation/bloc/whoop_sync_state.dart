part of 'whoop_sync_bloc.dart';

@freezed
abstract class WhoopSyncState with _$WhoopSyncState {
  const factory WhoopSyncState({
    Failure? error,
    WhoopModel? whoopDetail,
    @Default(Statuses.initial) Statuses status,
  }) = _WhoopSyncState;
  const WhoopSyncState._();
}
