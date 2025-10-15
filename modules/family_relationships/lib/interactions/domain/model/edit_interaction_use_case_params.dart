class EditInteractionUseCaseParams {
  const EditInteractionUseCaseParams({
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
