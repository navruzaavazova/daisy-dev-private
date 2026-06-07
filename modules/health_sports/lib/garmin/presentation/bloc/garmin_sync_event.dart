part of 'garmin_sync_bloc.dart';

@immutable
abstract class GarminSyncEvent {
  const GarminSyncEvent();
}

class SyncGarminSyncEvent extends GarminSyncEvent {
  const SyncGarminSyncEvent();
}

class UnsyncGarminSyncEvent extends GarminSyncEvent {
  const UnsyncGarminSyncEvent();
}

class DisconnectGarminSyncEvent extends GarminSyncEvent {
  const DisconnectGarminSyncEvent();
}
