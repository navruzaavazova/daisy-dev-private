// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportRequestDto _$SupportRequestDtoFromJson(Map<String, dynamic> json) =>
    SupportRequestDto(
      topic: json['topic'] as String,
      email: json['email'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$SupportRequestDtoToJson(SupportRequestDto instance) =>
    <String, dynamic>{
      'topic': instance.topic,
      'email': instance.email,
      'message': instance.message,
    };
