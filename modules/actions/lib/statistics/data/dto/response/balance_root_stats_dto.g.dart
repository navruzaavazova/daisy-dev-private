// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_root_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceRootStatsDto _$BalanceRootStatsDtoFromJson(Map<String, dynamic> json) =>
    BalanceRootStatsDto(
      period: json['period'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => BalanceStatsDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BalanceRootStatsDtoToJson(
        BalanceRootStatsDto instance) =>
    <String, dynamic>{
      'period': instance.period,
      'data': instance.data,
    };
