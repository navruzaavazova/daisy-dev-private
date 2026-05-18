// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_query_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskQueryRequestDto _$TaskQueryRequestDtoFromJson(Map<String, dynamic> json) =>
    TaskQueryRequestDto(
      completedDateFrom: json['completed_date_from'] as String?,
      completedDateTo: json['completed_date_to'] as String?,
      endDateFrom: json['end_date_from'] as String?,
      endDateTo: json['end_date_to'] as String?,
      isVoiceAdded: json['is_voice_added'] as bool?,
      ordering: json['ordering'] as String?,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['page_size'] as num?)?.toInt(),
      search: json['search'] as String?,
      startDateFrom: json['start_date_from'] as String?,
      startDateTo: json['start_date_to'] as String?,
      status: json['status'] as String?,
      subCategory: (json['sub_category'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TaskQueryRequestDtoToJson(
        TaskQueryRequestDto instance) =>
    <String, dynamic>{
      if (instance.completedDateFrom case final value?)
        'completed_date_from': value,
      if (instance.completedDateTo case final value?)
        'completed_date_to': value,
      if (instance.endDateFrom case final value?) 'end_date_from': value,
      if (instance.endDateTo case final value?) 'end_date_to': value,
      if (instance.isVoiceAdded case final value?) 'is_voice_added': value,
      if (instance.ordering case final value?) 'ordering': value,
      if (instance.page case final value?) 'page': value,
      if (instance.pageSize case final value?) 'page_size': value,
      if (instance.search case final value?) 'search': value,
      if (instance.startDateFrom case final value?) 'start_date_from': value,
      if (instance.startDateTo case final value?) 'start_date_to': value,
      if (instance.status case final value?) 'status': value,
      if (instance.subCategory case final value?) 'sub_category': value,
    };
