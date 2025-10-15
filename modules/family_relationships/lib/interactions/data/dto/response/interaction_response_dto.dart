import 'package:freezed_annotation/freezed_annotation.dart';

part 'interaction_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class InteractionResponseDto {
  const InteractionResponseDto({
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

  factory InteractionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InteractionResponseDtoFromJson(json);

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

// // Response Body
// {
//   "id": 0,
//   "user": 0,
//   "user_email": "string",
//   "contact_name": "string",
//   "interaction_type": "call",
//   "interaction_type_display": "string",
//   "emotional_state": "happy",
//   "emotional_state_display": "string",
//   "comment": "string",
//   "created_at": "2025-10-13T10:16:28.137Z",
//   "updated_at": "2025-10-13T10:16:28.137Z"
// }