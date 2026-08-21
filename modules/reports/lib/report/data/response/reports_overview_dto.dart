import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'reports_overview_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportsOverviewDto {
  const ReportsOverviewDto({
    this.period,
    this.startDate,
    this.endDate,
    this.work,
    this.health,
    this.relaxation,
    this.familyRelationships,
    this.finance,
  });

  factory ReportsOverviewDto.fromJson(Map<String, dynamic> json) =>
      _$ReportsOverviewDtoFromJson(json);

  final String? period;
  final String? startDate;
  final String? endDate;
  final WorkReportDto? work;
  final HealthReportDto? health;
  final RelaxationReportDto? relaxation;
  final FamilyRelationshipsDto? familyRelationships;
  final FinanceReportDto? finance;
}

// {
//   "period": "weekly",
//   "start_date": "2026-08-11",
//   "end_date": "2026-08-17",
//   "work": { ... },
//   "health": { ... },
//   "relaxation": { ... },
//   "family_relationships": { ... },
//   "finance": { ... }
// }
