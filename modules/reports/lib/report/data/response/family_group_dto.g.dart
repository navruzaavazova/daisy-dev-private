// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'family_group_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FamilyGroupDto _$FamilyGroupDtoFromJson(Map<String, dynamic> json) =>
    FamilyGroupDto(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      icon: json['icon'] as String?,
      color: json['color'] as String?,
      interactionScore: (json['interaction_score'] as num?)?.toInt(),
      lastContactedAt: json['last_contacted_at'] as String?,
    );

Map<String, dynamic> _$FamilyGroupDtoToJson(FamilyGroupDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'color': instance.color,
      'interaction_score': instance.interactionScore,
      'last_contacted_at': instance.lastContactedAt,
    };
