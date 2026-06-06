// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskStatsDto _$TaskStatsDtoFromJson(Map<String, dynamic> json) => TaskStatsDto(
      date: json['date'] as String,
      dateCompact: (json['date_compact'] as num).toInt(),
      weekday: json['weekday'] as String,
      weekdayCompact: json['weekday_compact'] as String,
      completed: (json['completed'] as num).toInt(),
      notCompleted: (json['not_completed'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      completionPercentage: (json['completion_percentage'] as num).toDouble(),
      completionPercentageCompact:
          (json['completion_percentage_compact'] as num).toInt(),
    );

Map<String, dynamic> _$TaskStatsDtoToJson(TaskStatsDto instance) =>
    <String, dynamic>{
      'date': instance.date,
      'date_compact': instance.dateCompact,
      'weekday': instance.weekday,
      'weekday_compact': instance.weekdayCompact,
      'completed': instance.completed,
      'not_completed': instance.notCompleted,
      'total': instance.total,
      'completion_percentage': instance.completionPercentage,
      'completion_percentage_compact': instance.completionPercentageCompact,
    };
