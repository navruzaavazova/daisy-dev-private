// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_crud_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiCrudDto _$AiCrudDtoFromJson(Map<String, dynamic> json) => AiCrudDto(
      success: json['success'] as bool,
      detail: json['detail'] as String,
      transcription: json['transcription'] as String,
    );

Map<String, dynamic> _$AiCrudDtoToJson(AiCrudDto instance) => <String, dynamic>{
      'success': instance.success,
      'detail': instance.detail,
      'transcription': instance.transcription,
    };
