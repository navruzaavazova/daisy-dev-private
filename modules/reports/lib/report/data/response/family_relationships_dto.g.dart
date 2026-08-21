// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_relationships_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FamilyRelationshipsDto _$FamilyRelationshipsDtoFromJson(
        Map<String, dynamic> json) =>
    FamilyRelationshipsDto(
      overallFamilyRelationshipsPercentage:
          json['overall_family_relationships_percentage'] as num?,
      recentInteraction: json['recent_interaction'] == null
          ? null
          : RecentInteractionDto.fromJson(
              json['recent_interaction'] as Map<String, dynamic>),
      groups: (json['groups'] as List<dynamic>?)
          ?.map((e) => FamilyGroupDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FamilyRelationshipsDtoToJson(
        FamilyRelationshipsDto instance) =>
    <String, dynamic>{
      'overall_family_relationships_percentage':
          instance.overallFamilyRelationshipsPercentage,
      'recent_interaction': instance.recentInteraction,
      'groups': instance.groups,
    };
