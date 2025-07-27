// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorDto _$ErrorDtoFromJson(Map<String, dynamic> json) => ErrorDto(
      error: json['error'] as String?,
      password: (json['password'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      confirmPassword: (json['confirm_password'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      nonFieldErrors: (json['non_field_errors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      email:
          (json['email'] as List<dynamic>?)?.map((e) => e as String).toList(),
      firstName: (json['first_name'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      detail:
          (json['detail'] as List<dynamic>?)?.map((e) => e as String).toList(),
      newPassword: (json['new_password'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ErrorDtoToJson(ErrorDto instance) => <String, dynamic>{
      'error': instance.error,
      'detail': instance.detail,
      'password': instance.password,
      'confirm_password': instance.confirmPassword,
      'new_password': instance.newPassword,
      'non_field_errors': instance.nonFieldErrors,
      'email': instance.email,
      'first_name': instance.firstName,
    };
