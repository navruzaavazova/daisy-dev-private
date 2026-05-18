import 'package:actions/tasks/data/dto/response/task_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tasks_list_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TasksListDto {
  const TasksListDto({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  factory TasksListDto.fromJson(Map<String, dynamic> json) =>
      _$TasksListDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<TaskDto> results;
}
