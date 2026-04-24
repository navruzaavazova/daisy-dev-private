import 'package:reports/reports.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'export_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ExportResponse extends BaseResponse<ExportDto> {
  ExportResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ExportResponse.fromJson(Map<String, dynamic> json) =>
      _$ExportResponseFromJson(json);
}
