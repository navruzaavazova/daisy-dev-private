part of 'garmin_sync_bloc.dart';


@freezed
abstract class GarminSyncState with _$GarminSyncState {
  const factory GarminSyncState({
    Failure? error,
    GarminModel? url,
    @Default(Statuses.initial) Statuses status,
  }) = _GarminSyncState;
  const GarminSyncState._();
}
