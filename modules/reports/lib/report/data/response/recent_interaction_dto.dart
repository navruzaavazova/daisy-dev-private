import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_interaction_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RecentInteractionDto {
  const RecentInteractionDto({
    this.id,
    this.interactionType,
    this.interactionTypeDisplay,
    this.title,
    this.occurredAt,
    this.personId,
    this.personDisplayName,
  });

  factory RecentInteractionDto.fromJson(Map<String, dynamic> json) =>
      _$RecentInteractionDtoFromJson(json);

  final int? id;
  final String? interactionType;
  final String? interactionTypeDisplay;
  final String? title;
  final String? occurredAt;
  final int? personId;
  final String? personDisplayName;
}

// "recent_interaction": {
//   "id": 42,
//   "interaction_type": "call",
//   "interaction_type_display": "Call",
//   "title": "Weekly call",
//   "occurred_at": "2026-08-16T14:30:00Z",
//   "person_id": 7,
//   "person_display_name": "Mom"
// }
