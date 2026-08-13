// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_overview_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportsOverviewResponse _$ReportsOverviewResponseFromJson(
        Map<String, dynamic> json) =>
    ReportsOverviewResponse(
      data: json['data'] == null
          ? null
          : ReportsOverviewDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ReportsOverviewResponseToJson(
        ReportsOverviewResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
