// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_crud_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiCrudResponse _$AiCrudResponseFromJson(Map<String, dynamic> json) =>
    AiCrudResponse(
      data: json['data'] == null
          ? null
          : AiCrudDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$AiCrudResponseToJson(AiCrudResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
