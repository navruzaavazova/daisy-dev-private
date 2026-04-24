import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_interaction_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CreateInteractionRequestDto {
  const CreateInteractionRequestDto({
    required this.contactName,
    required this.interactionType,
    required this.emotionalState,
    required this.comment,
  });
  final String contactName;
  final String interactionType;
  final String emotionalState;
  final String comment;

  Map<String, dynamic> toJson() => _$CreateInteractionRequestDtoToJson(this);
}

// Request Body
// {
//   "contact_name": "string",
//   "interaction_type": "call",
//   "emotional_state": "happy",
//   "comment": "string"
// }
