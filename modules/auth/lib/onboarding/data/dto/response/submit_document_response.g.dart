// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_document_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitDocumentResponse _$SubmitDocumentResponseFromJson(
        Map<String, dynamic> json) =>
    SubmitDocumentResponse(
      data: json['data'] == null
          ? null
          : SubmitDocumentDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
