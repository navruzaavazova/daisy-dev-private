// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BalanceStatsResponse _$BalanceStatsResponseFromJson(
        Map<String, dynamic> json) =>
    BalanceStatsResponse(
      data: json['data'] == null
          ? null
          : BalanceStatsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$BalanceStatsResponseToJson(
        BalanceStatsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
