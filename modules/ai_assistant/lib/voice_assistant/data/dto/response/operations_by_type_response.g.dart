// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operations_by_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OperationsByTypeResponse _$OperationsByTypeResponseFromJson(
        Map<String, dynamic> json) =>
    OperationsByTypeResponse(
      data: json['data'] == null
          ? null
          : OperationsByTypeDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$OperationsByTypeResponseToJson(
        OperationsByTypeResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
