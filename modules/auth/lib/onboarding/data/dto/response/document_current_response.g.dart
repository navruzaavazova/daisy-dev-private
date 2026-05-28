// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_current_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentCurrentResponse _$DocumentCurrentResponseFromJson(
        Map<String, dynamic> json) =>
    DocumentCurrentResponse(
      data: json['data'] == null
          ? null
          : DocumentCurrentDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );
