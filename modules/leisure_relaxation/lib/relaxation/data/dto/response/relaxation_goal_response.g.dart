// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_goal_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationGoalResponse _$RelaxationGoalResponseFromJson(Map<String, dynamic> json) => RelaxationGoalResponse(
      data: json['data'] == null ? null : RelaxationGoalDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$RelaxationGoalResponseToJson(RelaxationGoalResponse instance) => <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
