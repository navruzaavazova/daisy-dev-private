class CreateInteractionUseCaseParams {
  const CreateInteractionUseCaseParams({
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
