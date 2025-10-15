import 'package:freezed_annotation/freezed_annotation.dart';

part 'edit_interaction_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class EditInteractionRequestDto {
  const EditInteractionRequestDto({
    this.contactName,
    this.interactionType,
    this.emotionalState,
    this.comment,
  });
  final String? contactName;
  final String? interactionType;
  final String? emotionalState;
  final String? comment;

  Map<String, dynamic> toJson() => _$EditInteractionRequestDtoToJson(this);
}

// Request Body
// {
//   "contact_name": "string",
//   "interaction_type": "call",
//   "emotional_state": "happy",
//   "comment": "string"
// }
