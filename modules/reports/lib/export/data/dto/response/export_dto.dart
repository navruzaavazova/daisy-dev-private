import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'export_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExportDto {
  const ExportDto({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  factory ExportDto.fromJson(Map<String, dynamic> json) => _$ExportDtoFromJson(json);

  final int? count;
  final String? next;
  final String? previous;
  final List<ExportReportDto>? results;
}
