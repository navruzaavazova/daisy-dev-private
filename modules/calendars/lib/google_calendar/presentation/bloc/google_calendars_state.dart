part of 'google_calendars_bloc.dart';

@freezed
abstract class GoogleCalendarsState with _$GoogleCalendarsState {
  const factory GoogleCalendarsState({
    Failure? error,
    List<GoogleCalendarsModel>? calendars,
    @Default(Statuses.initial) Statuses status,
  }) = _GoogleCalendarsState;
  const GoogleCalendarsState._();
}
