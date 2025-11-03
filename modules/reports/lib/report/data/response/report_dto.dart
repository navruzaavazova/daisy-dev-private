import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportDto {
  const ReportDto({
    this.categoryId,
    this.categoryName,
    this.categorySlug,
    this.plannedHours,
    this.actualHours,
    this.difference,
    this.percentage,
    this.balanceStatus,
    this.period,
    this.startDate,
    this.endDate,
    this.subcategories,
    this.aiInsights,
  });


  factory ReportDto.fromJson(Map<String, dynamic> json) =>
      _$ReportDtoFromJson(json);

  final int? categoryId;
  final String? categoryName;
  final String? categorySlug;
  final num? plannedHours;
  final num? actualHours;
  final num? difference;
  final num? percentage;
  final String? balanceStatus;
  final String? period;
  final String? startDate;
  final String? endDate;
  final List<ReportSubcategoryDto>? subcategories;
  final List<ReportAiInsightDto>? aiInsights;

}
