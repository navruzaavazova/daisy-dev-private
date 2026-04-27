// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_root_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceRootStatsResponse _$BalanceRootStatsResponseFromJson(
        Map<String, dynamic> json) =>
    BalanceRootStatsResponse(
      data: json['data'] == null
          ? null
          : BalanceRootStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$BalanceRootStatsResponseToJson(
        BalanceRootStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
