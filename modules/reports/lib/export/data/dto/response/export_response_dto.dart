import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'export_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExportResponseDto {
  const ExportResponseDto({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  factory ExportResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExportResponseDtoFromJson(json);

  final int? count;
  final String? next;
  final String? previous;
  final List<ExportReportDto>? results;
}
