import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/repository/tasks_repository.dart';
import 'package:common_base/common_base.dart';

class GetTasksUseCase extends UseCase<TasksListModel, TasksQueryModel> {
  const GetTasksUseCase({required TasksRepository repository})
      : _repository = repository;

  final TasksRepository _repository;

  @override
  Future<TasksListModel> makeRequest(TasksQueryModel params) {
    return _repository.getTasks(params);
  }
}
