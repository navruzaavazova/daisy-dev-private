import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'report_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportDto {
  const ReportDto({
    this.reportData,
  });

  factory ReportDto.fromJson(Map<String, dynamic> json) => _$ReportDtoFromJson(json);

  final List<ReportDto>? reportData;
}
