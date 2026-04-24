// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpDto _$SignUpDtoFromJson(Map<String, dynamic> json) => SignUpDto(
      firstName: json['first_name'] as String,
      email: json['email'] as String,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$SignUpDtoToJson(SignUpDto instance) => <String, dynamic>{
      'first_name': instance.firstName,
      'email': instance.email,
      'is_active': instance.isActive,
    };
