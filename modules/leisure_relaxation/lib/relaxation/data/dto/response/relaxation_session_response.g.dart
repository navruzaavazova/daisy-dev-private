// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relaxation_session_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelaxationSessionResponse _$RelaxationSessionResponseFromJson(Map<String, dynamic> json) => RelaxationSessionResponse(
      data: json['data'] == null ? null : RelaxationSessionDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$RelaxationSessionResponseToJson(RelaxationSessionResponse instance) => <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
