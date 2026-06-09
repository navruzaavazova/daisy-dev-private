part of 'whoop_sync_bloc.dart';

@immutable
abstract class WhoopSyncEvent {
  const WhoopSyncEvent();
}

class SyncWhoopSyncEvent extends WhoopSyncEvent {
  const SyncWhoopSyncEvent();
}

class UnsyncWhoopSyncEvent extends WhoopSyncEvent {
  const UnsyncWhoopSyncEvent();
}

class DisconnectWhoopSyncEvent extends WhoopSyncEvent {
  const DisconnectWhoopSyncEvent();
}
