import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'task_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TaskStatsResponse extends BaseResponse<List<TaskStatsDto>> {
  TaskStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory TaskStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$TaskStatsResponseFromJson(json);
}
