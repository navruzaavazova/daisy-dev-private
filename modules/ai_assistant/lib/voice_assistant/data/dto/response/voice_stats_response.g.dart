// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceStatsResponse _$VoiceStatsResponseFromJson(Map<String, dynamic> json) =>
    VoiceStatsResponse(
      data: json['data'] == null
          ? null
          : VoiceStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$VoiceStatsResponseToJson(VoiceStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
