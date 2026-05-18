import 'package:actions/tasks/data/dto/dto.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class TasksRemoteDataSource {
  const TasksRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<TasksListResponse> getTasksList(TaskQueryRequestDto query) async {
    return _apiService.get(
      Endpoints.tasks,
      params: query.toJson(),
      parser: ObjectParser(TasksListResponse.fromJson),
    );
  }

  Future<TaskResponse> createTask(CreateTaskRequestDto request) async {
    return _apiService.post(
      Endpoints.tasks,
      body: request.toJson(),
      parser: ObjectParser(TaskResponse.fromJson),
    );
  }
}
