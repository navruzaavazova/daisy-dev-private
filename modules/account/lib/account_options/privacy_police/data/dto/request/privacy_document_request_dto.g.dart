// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_document_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivacyDocumentRequestDto _$PrivacyDocumentRequestDtoFromJson(
        Map<String, dynamic> json) =>
    PrivacyDocumentRequestDto(
      slug: json['slug'] as String,
      language: json['language'] as String?,
    );

Map<String, dynamic> _$PrivacyDocumentRequestDtoToJson(
        PrivacyDocumentRequestDto instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'language': instance.language,
    };
