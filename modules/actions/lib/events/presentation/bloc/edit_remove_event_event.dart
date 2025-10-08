part of 'edit_remove_event_bloc.dart';

@immutable
abstract class EditRemoveEventEvent {
  const EditRemoveEventEvent();
}

class SetEditEventEvent extends EditRemoveEventEvent {
  const SetEditEventEvent({
    this.customId,
    required this.title,
    required this.description,
    required this.category,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.source,
    required this.relatedPeople,
    required this.isGoogleSync,
    required this.isAppleSync,
    required this.id,
  });
  final String? customId;
  final String title;
  final String description;
  final int category;
  final String source;
  final String status;
  final DateTime startDate;
  final DateTime endDate;
  final List<int> relatedPeople;
  final bool isGoogleSync;
  final bool isAppleSync;
  final EventId id;
}

class DeleteEventEvent extends EditRemoveEventEvent {
  const DeleteEventEvent({required this.id});

  final EventId id;
}

class EventStartDate extends EditRemoveEventEvent {
  const EventStartDate({required this.date});
  final DateTime date;
}

class EventEndDate extends EditRemoveEventEvent {
  const EventEndDate({required this.date});
  final DateTime date;
}
