import 'package:actions/tasks/data/data.dart';
import 'package:actions/tasks/domain/domain.dart';
import 'package:actions/tasks/presentation/presentation.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class TasksDiModule extends BaseDiModule {
  const TasksDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<TasksRemoteDataSource>(
      () => TasksRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<TasksRepository>(
      () => TasksRepositoryImpl(
        remoteDataSource: getIt<TasksRemoteDataSource>(),
        calendarSync: getIt<TaskCalendarSyncService>(),
      ),
    );

    getIt.registerFactory<GetTasksUseCase>(
      () => GetTasksUseCase(repository: getIt<TasksRepository>()),
    );

    getIt.registerFactory<UpdateTaskUseCase>(
      () => UpdateTaskUseCase(repository: getIt<TasksRepository>()),
    );

    getIt.registerFactory<DeleteTaskUseCase>(
      () => DeleteTaskUseCase(repository: getIt<TasksRepository>()),
    );

    getIt.registerFactory<GetTasksBloc>(
      () => GetTasksBloc(
        getTasksUseCase: getIt<GetTasksUseCase>(),
        updateTaskUseCase: getIt<UpdateTaskUseCase>(),
        deleteTaskUseCase: getIt<DeleteTaskUseCase>(),
      ),
    );

    // Seeded with the tapped task at open time (param1).
    getIt.registerFactoryParam<TaskDetailCubit, TaskModel, void>(
      (task, _) => TaskDetailCubit(
        task: task,
        updateTask: getIt<UpdateTaskUseCase>(),
        deleteTask: getIt<DeleteTaskUseCase>(),
      ),
    );
  }
}
