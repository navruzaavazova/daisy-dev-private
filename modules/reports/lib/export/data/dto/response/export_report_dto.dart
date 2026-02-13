import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'export_report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExportReportDto {
  const ExportReportDto({
    this.results,
    required this.id,
    required this.user,
    required this.userEmail,
    required this.period,
    required this.periodDisplay,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ExportReportDto.fromJson(Map<String, dynamic> json) =>
      _$ExportReportDtoFromJson(json);

  final int id;
  final int user;
  final String userEmail;
  final String period;
  final String periodDisplay;
  final String startDate;
  final String endDate;
  final String createdAt;
  final String updatedAt;
  final ReportResponseDto? results;
}

/// Response
// "period": "month",
// "period_display": "Month",
// "start_date": "2025-12-01",
// "end_date": "2025-12-31",
// "created_at": "2025-12-16T12:00:42.892877+05:00",
// "updated_at": "2025-12-16T12:00:42.892890+05:00"