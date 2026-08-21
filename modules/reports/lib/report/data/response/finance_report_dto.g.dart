// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finance_report_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FinanceReportDto _$FinanceReportDtoFromJson(Map<String, dynamic> json) =>
    FinanceReportDto(
      totalTargetAmount: json['total_target_amount'] as num?,
      totalCurrentAmount: json['total_current_amount'] as num?,
      overallProgressPercentage: json['overall_progress_percentage'] as num?,
      accumulatedToTargetRatio: json['accumulated_to_target_ratio'] as num?,
      goals: (json['goals'] as List<dynamic>?)
          ?.map((e) => FinanceGoalDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FinanceReportDtoToJson(FinanceReportDto instance) =>
    <String, dynamic>{
      'total_target_amount': instance.totalTargetAmount,
      'total_current_amount': instance.totalCurrentAmount,
      'overall_progress_percentage': instance.overallProgressPercentage,
      'accumulated_to_target_ratio': instance.accumulatedToTargetRatio,
      'goals': instance.goals,
    };
