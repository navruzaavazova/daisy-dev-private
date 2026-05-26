import 'package:actions/tasks/data/data_source/tasks_remote_data_source.dart';
import 'package:actions/tasks/data/dto/request/create_task_request_dto.dart';
import 'package:actions/tasks/data/dto/request/patch_task_request_dto.dart';
import 'package:actions/tasks/data/dto/request/task_query_request_dto.dart';
import 'package:actions/tasks/data/mappers/task_mapper.dart';
import 'package:actions/tasks/data/mappers/tasks_list_mapper.dart';
import 'package:actions/tasks/domain/models/models.dart';
import 'package:actions/tasks/domain/repository/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  const TasksRepositoryImpl({required TasksRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final TasksRemoteDataSource _remoteDataSource;

  @override
  Future<TasksListModel> getTasks(TasksQueryModel query) async {
    final response = await _remoteDataSource.getTasksList(
      TaskQueryRequestDto(
        completedDateFrom: query.completedDateFrom,
        completedDateTo: query.completedDateTo,
        endDateFrom: query.endDateFrom,
        endDateTo: query.endDateTo,
        isVoiceAdded: query.isVoiceAdded,
        ordering: query.ordering,
        page: query.page,
        pageSize: query.pageSize,
        search: query.search,
        startDateFrom: query.startDateFrom,
        startDateTo: query.startDateTo,
        status: query.status,
        subCategory: query.subCategory,
      ),
    );

    final data = response.data;
    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<TaskModel> createTask(CreateTaskParams params) async {
    final response = await _remoteDataSource.createTask(
      CreateTaskRequestDto(
        title: params.title,
        // Backend wants UTC ISO-8601 (the swagger example uses a `Z` suffix).
        startTime: params.startTime.toUtc().toIso8601String(),
        endTime: params.endTime.toUtc().toIso8601String(),
        status: params.status,
        isVoiceAdded: params.isVoiceAdded,
      ),
    );

    final data = response.data;
    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<TaskModel> updateTask(PatchTaskParams params) async {
    final response = await _remoteDataSource.patchTask(
      params.id,
      PatchTaskRequestDto(
        title: params.title,
        // null DateTimes stay null → omitted from the body (partial update).
        startTime: params.startTime?.toUtc().toIso8601String(),
        endTime: params.endTime?.toUtc().toIso8601String(),
        status: params.status,
        isVoiceAdded: params.isVoiceAdded,
      ),
    );

    final data = response.data;
    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<void> deleteTask(int id) => _remoteDataSource.deleteTask(id);
}
