import 'package:actions/tasks/domain/repository/tasks_repository.dart';
import 'package:common_base/common_base.dart';

class DeleteTaskUseCase extends UseCase<void, int> {
  const DeleteTaskUseCase({required TasksRepository repository})
      : _repository = repository;

  final TasksRepository _repository;

  @override
  Future<void> makeRequest(int id) {
    return _repository.deleteTask(id);
  }
}
