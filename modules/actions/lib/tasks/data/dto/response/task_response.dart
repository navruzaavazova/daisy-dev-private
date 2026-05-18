import 'package:actions/tasks/data/dto/response/task_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'task_response.g.dart';

/// Single-task envelope used by the POST endpoint. The list endpoint uses
/// [TasksListResponse] instead — separate wrappers because `data` is a
/// single object here, not a paginated list.
@JsonSerializable(fieldRename: FieldRename.snake)
class TaskResponse extends BaseResponse<TaskDto> {
  TaskResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory TaskResponse.fromJson(Map<String, dynamic> json) =>
      _$TaskResponseFromJson(json);
}
