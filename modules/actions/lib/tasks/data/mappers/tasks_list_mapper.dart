import 'package:actions/tasks/data/dto/response/tasks_list_dto.dart';
import 'package:actions/tasks/data/mappers/task_mapper.dart';
import 'package:actions/tasks/domain/models/tasks_list_model.dart';

extension TasksListMapper on TasksListDto {
  TasksListModel toEntity() {
    return TasksListModel(
      count: count,
      next: next,
      previous: previous,
      results: results.map((dto) => dto.toEntity()).toList(),
    );
  }
}
