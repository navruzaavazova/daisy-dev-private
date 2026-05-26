import 'package:actions/tasks/domain/models/models.dart';

abstract interface class TasksRepository {
  Future<TasksListModel> getTasks(TasksQueryModel query);
  Future<TaskModel> createTask(CreateTaskParams params);
  Future<TaskModel> updateTask(PatchTaskParams params);
  Future<void> deleteTask(int id);
}
