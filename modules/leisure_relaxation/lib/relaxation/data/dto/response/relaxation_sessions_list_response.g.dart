// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_sessions_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationSessionsListResponse _$RelaxationSessionsListResponseFromJson(Map<String, dynamic> json) =>
    RelaxationSessionsListResponse(
      data: json['data'] == null ? null : RelaxationSessionsListDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$RelaxationSessionsListResponseToJson(RelaxationSessionsListResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
