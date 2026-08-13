import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'family_relationships_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class FamilyRelationshipsDto {
  const FamilyRelationshipsDto({
    this.overallFamilyRelationshipsPercentage,
    this.recentInteraction,
    this.groups,
  });

  factory FamilyRelationshipsDto.fromJson(Map<String, dynamic> json) =>
      _$FamilyRelationshipsDtoFromJson(json);

  final num? overallFamilyRelationshipsPercentage;
  final RecentInteractionDto? recentInteraction;
  final List<FamilyGroupDto>? groups;
}

// "family_relationships": {
//   "overall_family_relationships_percentage": 50,
//   "recent_interaction": { ... },
//   "groups": [ { ... } ]
// }
