// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceStatsResponseDto _$VoiceStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    VoiceStatsResponseDto(
      totalOperations: (json['total_operations'] as num).toInt(),
      successfulOperations: (json['successful_operations'] as num).toInt(),
      failedOperations: (json['failed_operations'] as num).toInt(),
      operationsByType: OperationsByTypeResponseDto.fromJson(
          json['operations_by_type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VoiceStatsResponseDtoToJson(
        VoiceStatsResponseDto instance) =>
    <String, dynamic>{
      'total_operations': instance.totalOperations,
      'successful_operations': instance.successfulOperations,
      'failed_operations': instance.failedOperations,
      'operations_by_type': instance.operationsByType,
    };
