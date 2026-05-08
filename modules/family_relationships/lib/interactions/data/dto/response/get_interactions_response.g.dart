// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_interactions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetInteractionsResponse _$GetInteractionsResponseFromJson(
        Map<String, dynamic> json) =>
    GetInteractionsResponse(
      data: json['data'] == null
          ? null
          : GetInteractionsDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$GetInteractionsResponseToJson(
        GetInteractionsResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
