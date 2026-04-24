// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceStatsDto _$VoiceStatsDtoFromJson(Map<String, dynamic> json) =>
    VoiceStatsDto(
      totalOperations: (json['total_operations'] as num).toInt(),
      successfulOperations: (json['successful_operations'] as num).toInt(),
      failedOperations: (json['failed_operations'] as num).toInt(),
      operationsByType: OperationsByTypeDto.fromJson(
          json['operations_by_type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VoiceStatsDtoToJson(VoiceStatsDto instance) =>
    <String, dynamic>{
      'total_operations': instance.totalOperations,
      'successful_operations': instance.successfulOperations,
      'failed_operations': instance.failedOperations,
      'operations_by_type': instance.operationsByType,
    };
