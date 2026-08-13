import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:reports/reports.dart';

part 'reports_overview_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportsOverviewResponse extends BaseResponse<ReportsOverviewDto> {
  ReportsOverviewResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ReportsOverviewResponse.fromJson(Map<String, dynamic> json) =>
      _$ReportsOverviewResponseFromJson(json);
}
