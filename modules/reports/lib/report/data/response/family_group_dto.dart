import 'package:freezed_annotation/freezed_annotation.dart';

part 'family_group_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FamilyGroupDto {
  const FamilyGroupDto({
    this.id,
    this.name,
    this.icon,
    this.color,
    this.interactionScore,
    this.lastContactedAt,
  });

  factory FamilyGroupDto.fromJson(Map<String, dynamic> json) =>
      _$FamilyGroupDtoFromJson(json);

  final int? id;
  final String? name;
  final String? icon;
  final String? color;
  final int? interactionScore;
  final String? lastContactedAt;
}

// {
//   "id": 1,
//   "name": "Family",
//   "icon": "family",
//   "color": "#BEC8F9",
//   "interaction_score": 80,
//   "last_contacted_at": "2026-08-16T14:30:00Z"
// }
