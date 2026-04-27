class InteractionModel {
  const InteractionModel({
    required this.id,
    required this.user,
    required this.userEmail,
    required this.contactName,
    required this.interactionType,
    required this.interactionTypeDisplay,
    required this.emotionalState,
    required this.emotionalStateDisplay,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
  });
  final int id;
  final int user;
  final String userEmail;
  final String contactName;
  final String interactionType;
  final String interactionTypeDisplay;
  final String emotionalState;
  final String emotionalStateDisplay;
  final String comment;
  final DateTime createdAt;
  final DateTime updatedAt;
}
