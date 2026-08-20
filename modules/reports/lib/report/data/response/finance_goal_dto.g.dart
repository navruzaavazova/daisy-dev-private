// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finance_goal_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FinanceGoalDto _$FinanceGoalDtoFromJson(Map<String, dynamic> json) =>
    FinanceGoalDto(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      goalType: json['goal_type'] as String?,
      targetAmount: json['target_amount'] as num?,
      currentAmount: json['current_amount'] as num?,
      progressPercentage: json['progress_percentage'] as num?,
      isActive: json['is_active'] as bool?,
      targetDate: json['target_date'] as String?,
    );

Map<String, dynamic> _$FinanceGoalDtoToJson(FinanceGoalDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'goal_type': instance.goalType,
      'target_amount': instance.targetAmount,
      'current_amount': instance.currentAmount,
      'progress_percentage': instance.progressPercentage,
      'is_active': instance.isActive,
      'target_date': instance.targetDate,
    };
