part of 'edit_apple_calendar_bloc.dart';

@immutable
abstract class EditAppleCalendarEvent {
  const EditAppleCalendarEvent();
}

class EditAppleEvent extends EditAppleCalendarEvent {
  const EditAppleEvent({
    required this.appleEvent,
    required this.calendarId,
  });
  final String calendarId;
  final AppleEventModel appleEvent;
}

class DeleteAppleCalendarEvent extends EditAppleCalendarEvent {
  const DeleteAppleCalendarEvent({
    required this.eventId,
    required this.calendarId,
  });
  final String eventId;
  final String calendarId;
}
