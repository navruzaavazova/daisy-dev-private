// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_document_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitDocumentRequestDto _$SubmitDocumentRequestDtoFromJson(
        Map<String, dynamic> json) =>
    SubmitDocumentRequestDto(
      email: json['email'] as String,
      consents: (json['consents'] as List<dynamic>)
          .map((e) => ConsentDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      source: json['source'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      website: json['website'] as String?,
    );

Map<String, dynamic> _$SubmitDocumentRequestDtoToJson(
        SubmitDocumentRequestDto instance) =>
    <String, dynamic>{
      'email': instance.email,
      'consents': instance.consents,
      'source': instance.source,
      'metadata': instance.metadata,
      'website': instance.website,
    };
