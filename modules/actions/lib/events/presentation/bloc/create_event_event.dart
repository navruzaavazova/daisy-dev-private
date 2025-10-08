part of 'create_event_bloc.dart';

@immutable
abstract class CreateEventEvent {
  const CreateEventEvent();
}

class SetCreateEventEvent extends CreateEventEvent {
  const SetCreateEventEvent({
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
  });
  final String? customId;
  final String title;
  final String description;
  final String source;
  final int category;
  final String status;
  final DateTime startDate;
  final DateTime endDate;
  final List<int> relatedPeople;
  final bool isGoogleSync;
  final bool isAppleSync;
}

class SelectStartDate extends CreateEventEvent {
  const SelectStartDate({required this.date});
  final DateTime date;
}

class SelectEndDate extends CreateEventEvent {
  const SelectEndDate({required this.date});
  final DateTime date;
}
