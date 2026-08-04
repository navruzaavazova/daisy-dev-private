// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_document_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivacyDocumentDto _$PrivacyDocumentDtoFromJson(Map<String, dynamic> json) =>
    PrivacyDocumentDto(
      id: (json['id'] as num).toInt(),
      document: json['document'] as String,
      documentType: json['document_type'] as String,
      documentTitle: json['document_title'] as String,
      version: json['version'] as String,
      language: json['language'] as String,
      content: json['content'] as String,
      summaryOfChanges: json['summary_of_changes'] as String?,
      effectiveDate: json['effective_date'] as String,
      isPublished: json['is_published'] as bool,
      publishedAt: json['published_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
