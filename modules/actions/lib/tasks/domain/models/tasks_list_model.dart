import 'package:actions/tasks/domain/models/task_model.dart';

class TasksListModel {
  const TasksListModel({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<TaskModel> results;

  bool get hasNext => next != null && next!.isNotEmpty;

  TasksListModel copyWith({
    int? count,
    String? next,
    String? previous,
    List<TaskModel>? results,
  }) {
    return TasksListModel(
      count: count ?? this.count,
      next: next ?? this.next,
      previous: previous ?? this.previous,
      results: results ?? this.results,
    );
  }
}
