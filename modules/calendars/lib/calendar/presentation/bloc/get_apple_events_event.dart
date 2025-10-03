part of 'get_apple_events_bloc.dart';

@immutable
abstract class GetAppleEventsEvent {
  const GetAppleEventsEvent();
}

class SetGetAppleEventsEvent extends GetAppleEventsEvent {
  const SetGetAppleEventsEvent({
    required this.calendarId,
    required this.from,
    required this.to,
  });
  final String calendarId;
  final DateTime from;
  final DateTime to;
}
