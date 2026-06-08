import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/groups/data/groups_remote_data_source.dart';
import 'package:flow_engine/features/social/groups/data/groups_repository_impl.dart';
import 'package:flow_engine/features/social/groups/domain/repository/groups_repository.dart';
import 'package:flow_engine/features/social/groups/domain/use_case/get_groups_use_case.dart';
import 'package:network/network.dart';

/// Registers the groups data → domain stack. The [GroupsCubit] is created
/// inline by the subcategory step from the use case, so it isn't registered
/// here.
class GroupsDiModule extends BaseDiModule {
  const GroupsDiModule();

  @override
  void initModule(GetIt getIt) {
    if (getIt.isRegistered<GetGroupsUseCase>()) return;

    getIt
      ..registerFactory<GroupsRemoteDataSource>(
        () => GroupsRemoteDataSource(apiService: getIt<ApiService>()),
      )
      ..registerFactory<GroupsRepository>(
        () => GroupsRepositoryImpl(
          remoteDataSource: getIt<GroupsRemoteDataSource>(),
        ),
      )
      ..registerFactory<GetGroupsUseCase>(
        () => GetGroupsUseCase(repository: getIt<GroupsRepository>()),
      );
  }
}
