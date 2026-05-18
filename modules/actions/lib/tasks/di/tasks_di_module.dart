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
      ),
    );

    getIt.registerFactory<GetTasksUseCase>(
      () => GetTasksUseCase(repository: getIt<TasksRepository>()),
    );

    getIt.registerFactory<GetTasksBloc>(
      () => GetTasksBloc(getTasksUseCase: getIt<GetTasksUseCase>()),
    );
  }
}
