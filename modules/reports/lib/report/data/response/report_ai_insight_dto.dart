import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_ai_insight_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportAiInsightDto {
  const ReportAiInsightDto({
    this.highlight,
    this.recommendation,
  });

  factory ReportAiInsightDto.fromJson(Map<String, dynamic> json) =>
      _$ReportAiInsightDtoFromJson(json);

  final String? highlight;
  final String? recommendation;
}
