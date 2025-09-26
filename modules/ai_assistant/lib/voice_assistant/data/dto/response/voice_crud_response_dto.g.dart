// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_crud_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceCrudResponseDto _$VoiceCrudResponseDtoFromJson(
        Map<String, dynamic> json) =>
    VoiceCrudResponseDto(
      success: json['success'] as bool,
      detail: json['detail'] as String,
      transcription: json['transcription'] as String,
      stats:
          VoiceStatsResponseDto.fromJson(json['stats'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VoiceCrudResponseDtoToJson(
        VoiceCrudResponseDto instance) =>
    <String, dynamic>{
      'success': instance.success,
      'detail': instance.detail,
      'transcription': instance.transcription,
      'stats': instance.stats,
    };
