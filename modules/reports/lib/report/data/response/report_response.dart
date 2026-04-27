import 'package:reports/reports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'report_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportResponse extends BaseResponse<List<ReportDto>> {
  ReportResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ReportResponse.fromJson(Map<String, dynamic> json) =>
      _$ReportResponseFromJson(json);
}
