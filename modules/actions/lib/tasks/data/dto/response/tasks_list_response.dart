import 'package:actions/tasks/data/dto/response/tasks_list_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'tasks_list_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TasksListResponse extends BaseResponse<TasksListDto> {
  TasksListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory TasksListResponse.fromJson(Map<String, dynamic> json) =>
      _$TasksListResponseFromJson(json);
}
