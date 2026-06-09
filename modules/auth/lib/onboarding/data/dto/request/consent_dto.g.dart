// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentDto _$ConsentDtoFromJson(Map<String, dynamic> json) => ConsentDto(
      documentSlug: json['document_slug'] as String,
      documentVersionId: (json['document_version_id'] as num).toInt(),
      accepted: json['accepted'] as bool,
    );

Map<String, dynamic> _$ConsentDtoToJson(ConsentDto instance) =>
    <String, dynamic>{
      'document_slug': instance.documentSlug,
      'document_version_id': instance.documentVersionId,
      'accepted': instance.accepted,
    };
