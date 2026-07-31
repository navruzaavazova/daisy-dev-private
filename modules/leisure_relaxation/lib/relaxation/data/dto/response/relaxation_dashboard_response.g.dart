// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_dashboard_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationDashboardResponse _$RelaxationDashboardResponseFromJson(Map<String, dynamic> json) =>
    RelaxationDashboardResponse(
      data: json['data'] == null ? null : RelaxationDashboardDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$RelaxationDashboardResponseToJson(RelaxationDashboardResponse instance) => <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
