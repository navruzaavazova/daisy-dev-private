// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_root_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceRootStatsResponseDto _$BalanceRootStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    BalanceRootStatsResponseDto(
      period: json['period'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              BalanceStatsResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BalanceRootStatsResponseDtoToJson(
        BalanceRootStatsResponseDto instance) =>
    <String, dynamic>{
      'period': instance.period,
      'data': instance.data,
    };
