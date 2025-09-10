part of 'create_event_bloc.dart';

@immutable
abstract class CreateEventEvent {
  const CreateEventEvent();
}

class SetCreateEventEvent extends CreateEventEvent {
  const SetCreateEventEvent({
    required this.customId,
    required this.title,
    required this.description,
    required this.category,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.relatedPeople,
    required this.isGoogleSync,
  });
  final String customId;
  final String title;
  final String description;
  final int category;
  final String status;
  final DateTime startDate;
  final DateTime endDate;
  final List<int> relatedPeople;
  final bool isGoogleSync;
}
