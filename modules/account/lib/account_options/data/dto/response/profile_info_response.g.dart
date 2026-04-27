// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileInfoResponse _$ProfileInfoResponseFromJson(Map<String, dynamic> json) =>
    ProfileInfoResponse(
      data: json['data'] == null
          ? null
          : ProfileInfoDto.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ProfileInfoResponseToJson(
        ProfileInfoResponse instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
      'message': instance.message,
    };
