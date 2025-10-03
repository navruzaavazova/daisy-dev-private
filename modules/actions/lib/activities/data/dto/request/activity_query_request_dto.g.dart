// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_query_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityQueryRequestDto _$ActivityQueryRequestDtoFromJson(
        Map<String, dynamic> json) =>
    ActivityQueryRequestDto(
      category: (json['category'] as num?)?.toInt(),
      endDateFrom: json['end_date_from'] == null
          ? null
          : DateTime.parse(json['end_date_from'] as String),
      endToDate: json['end_to_date'] == null
          ? null
          : DateTime.parse(json['end_to_date'] as String),
      isVoiceAdded: json['is_voice_added'] as bool?,
      ordering: json['ordering'] as String?,
      page: (json['page'] as num?)?.toInt(),
      pageSize: (json['page_size'] as num?)?.toInt(),
      q: json['q'] as String?,
      source: json['source'] as String?,
      startDateFrom: json['start_date_from'] == null
          ? null
          : DateTime.parse(json['start_date_from'] as String),
      startDateTo: json['start_date_to'] == null
          ? null
          : DateTime.parse(json['start_date_to'] as String),
      status: json['status'] as String?,
      subCategory: json['sub_category'] as String?,
      taskId: (json['task_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ActivityQueryRequestDtoToJson(
        ActivityQueryRequestDto instance) =>
    <String, dynamic>{
      if (instance.category case final value?) 'category': value,
      if (instance.endDateFrom?.toIso8601String() case final value?)
        'end_date_from': value,
      if (instance.endToDate?.toIso8601String() case final value?)
        'end_to_date': value,
      if (instance.isVoiceAdded case final value?) 'is_voice_added': value,
      if (instance.ordering case final value?) 'ordering': value,
      if (instance.page case final value?) 'page': value,
      if (instance.pageSize case final value?) 'page_size': value,
      if (instance.q case final value?) 'q': value,
      if (instance.source case final value?) 'source': value,
      if (instance.startDateFrom?.toIso8601String() case final value?)
        'start_date_from': value,
      if (instance.startDateTo?.toIso8601String() case final value?)
        'start_date_to': value,
      if (instance.status case final value?) 'status': value,
      if (instance.subCategory case final value?) 'sub_category': value,
      if (instance.taskId case final value?) 'task_id': value,
    };
