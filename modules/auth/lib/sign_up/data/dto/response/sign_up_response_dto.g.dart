// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpResponseDto _$SignUpResponseDtoFromJson(Map<String, dynamic> json) =>
    SignUpResponseDto(
      firstName: json['first_name'] as String,
      email: json['email'] as String,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$SignUpResponseDtoToJson(SignUpResponseDto instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'email': instance.email,
      'is_active': instance.isActive,
    };
