part of 'google_calendars_bloc.dart';

@immutable
abstract class GoogleCalendarsEvent {
  const GoogleCalendarsEvent();
}

class SetGoogleCalendarsEvent extends GoogleCalendarsEvent {
  const SetGoogleCalendarsEvent();
}
