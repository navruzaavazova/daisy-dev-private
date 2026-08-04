// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_document_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrivacyDocumentResponse _$PrivacyDocumentResponseFromJson(
        Map<String, dynamic> json) =>
    PrivacyDocumentResponse(
      data: json['data'] == null
          ? null
          : PrivacyDocumentDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
