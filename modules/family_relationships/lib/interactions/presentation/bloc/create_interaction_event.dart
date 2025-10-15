part of 'create_interaction_bloc.dart';

@immutable
abstract class CreateInteractionEvent {
  const CreateInteractionEvent();
}

class SetCreateInteractionEvent extends CreateInteractionEvent {
  const SetCreateInteractionEvent({
    required this.contactName,
    required this.interactionType,
    required this.emotionalState,
    required this.comment,
  });

  final String contactName;
  final String interactionType;
  final String emotionalState;
  final String comment;
}
