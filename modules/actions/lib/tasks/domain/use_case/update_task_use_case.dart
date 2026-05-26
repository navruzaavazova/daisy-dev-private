import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/repository/tasks_repository.dart';
import 'package:common_base/common_base.dart';

class UpdateTaskUseCase extends UseCase<TaskModel, PatchTaskParams> {
  const UpdateTaskUseCase({required TasksRepository repository})
      : _repository = repository;

  final TasksRepository _repository;

  @override
  Future<TaskModel> makeRequest(PatchTaskParams params) {
    return _repository.updateTask(params);
  }
}
