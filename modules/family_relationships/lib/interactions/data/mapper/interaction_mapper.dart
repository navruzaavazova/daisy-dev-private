import 'package:family_relationships/family_relationships.dart';

extension InteractionMapper on InteractionResponseDto {
  InteractionModel toEntity() {
    return InteractionModel(
      id: id,
      user: user,
      userEmail: userEmail,
      contactName: contactName,
      interactionType: interactionType,
      interactionTypeDisplay: interactionTypeDisplay,
      emotionalState: emotionalState,
      emotionalStateDisplay: emotionalStateDisplay,
      comment: comment,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
