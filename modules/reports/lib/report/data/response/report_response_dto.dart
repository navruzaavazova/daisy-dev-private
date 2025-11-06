import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reports/reports.dart';

part 'report_response_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportResponseDto {
  const ReportResponseDto({
    this.reportData,
  });

  factory ReportResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ReportResponseDtoFromJson(json);

  final List<ReportDto>? reportData;
}
