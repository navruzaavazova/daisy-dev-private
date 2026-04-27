import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'summary_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SummaryStatsResponse extends BaseResponse<SummaryStatsDto> {
  SummaryStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SummaryStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$SummaryStatsResponseFromJson(json);
}
