// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_crud_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiCrudResponseDto _$AiCrudResponseDtoFromJson(Map<String, dynamic> json) =>
    AiCrudResponseDto(
      success: json['success'] as bool,
      detail: json['detail'] as String,
      transcription: json['transcription'] as String,
    );

Map<String, dynamic> _$AiCrudResponseDtoToJson(AiCrudResponseDto instance) =>
    <String, dynamic>{
      'success': instance.success,
      'detail': instance.detail,
      'transcription': instance.transcription,
    };
