part of 'google_calendar_sync_bloc.dart';

@immutable
abstract class GoogleCalendarSyncEvent {
  const GoogleCalendarSyncEvent();
}

class LoadSyncStatusEvent extends GoogleCalendarSyncEvent {
  const LoadSyncStatusEvent();
}

class SelectCalendarEvent extends GoogleCalendarSyncEvent {
  const SelectCalendarEvent(this.calendarId);
  final String calendarId;
}

class SyncCalendarEvent extends GoogleCalendarSyncEvent {
  const SyncCalendarEvent();
}

class UnsyncCalendarEvent extends GoogleCalendarSyncEvent {
  const UnsyncCalendarEvent();
}
