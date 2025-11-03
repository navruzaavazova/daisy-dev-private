import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_report_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CreateReportRequestDto {
  const CreateReportRequestDto({required this.period});

  final String period;

  Map<String, dynamic> toJson() => _$CreateReportRequestDtoToJson(this);
}
