part of 'edit_delete_interaction_bloc.dart';

@immutable
abstract class EditDeleteInteractionEvent {
  const EditDeleteInteractionEvent();
}

class SetEditInteractionEvent extends EditDeleteInteractionEvent {
  const SetEditInteractionEvent({
    required this.interactionId,
    this.contactName,
    this.interactionType,
    this.emotionalState,
    this.comment,
  });
  final int interactionId;

  final String? contactName;
  final String? interactionType;
  final String? emotionalState;
  final String? comment;
}

class SetDeleteInteractionEvent extends EditDeleteInteractionEvent {
  const SetDeleteInteractionEvent({
    required this.id,
  });

  final int id;
}
