part of 'google_calendar_sync_bloc.dart';

@freezed
abstract class GoogleCalendarSyncState with _$GoogleCalendarSyncState {
  const factory GoogleCalendarSyncState({
    final Failure? error,
    final bool? syncEnabled,
    final String? calendarId,
    @Default(Statuses.initial) Statuses status,

  }) = _GoogleCalendarSyncState;
  const GoogleCalendarSyncState._();
}
