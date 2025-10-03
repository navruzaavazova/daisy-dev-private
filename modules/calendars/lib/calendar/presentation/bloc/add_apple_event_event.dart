part of 'add_apple_event_bloc.dart';

@immutable
abstract class AddAppleEventEvent {
  const AddAppleEventEvent();
}

class AddAppleEvent extends AddAppleEventEvent {
  const AddAppleEvent({
    required this.calendarId,
    required this.title,
    required this.startTime,
    required this.endTime,
  });
  final String calendarId;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
}
