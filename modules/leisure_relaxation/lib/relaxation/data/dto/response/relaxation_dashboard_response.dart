import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

part 'relaxation_dashboard_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class RelaxationDashboardResponse extends BaseResponse<RelaxationDashboardDto> {
  RelaxationDashboardResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory RelaxationDashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$RelaxationDashboardResponseFromJson(json);
}
