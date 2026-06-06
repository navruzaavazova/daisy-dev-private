import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/data_source/groups_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/groups_repository_impl.dart';
import 'package:family_relationships/family/domain/repository/groups_repository.dart';
import 'package:family_relationships/family/domain/use_case/get_group_members_use_case.dart';
import 'package:family_relationships/family/domain/use_case/get_group_statistics_use_case.dart';
import 'package:family_relationships/family/domain/use_case/get_groups_use_case.dart';
import 'package:family_relationships/family/presentation/bloc/groups/group_members_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/groups/group_statistics_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/groups/groups_bloc.dart';
import 'package:network/network.dart';

class FamilyDiModule extends BaseDiModule {
  const FamilyDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<GroupsRemoteDataSource>(
      () => GroupsRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<GroupsRepository>(
      () => GroupsRepositoryImpl(
        remoteDataSource: getIt<GroupsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetGroupsUseCase>(
      () => GetGroupsUseCase(repository: getIt<GroupsRepository>()),
    );

    getIt.registerFactory<GetGroupMembersUseCase>(
      () => GetGroupMembersUseCase(repository: getIt<GroupsRepository>()),
    );

    getIt.registerFactory<GetGroupStatisticsUseCase>(
      () => GetGroupStatisticsUseCase(repository: getIt<GroupsRepository>()),
    );

    getIt.registerFactory<GroupsBloc>(
      () => GroupsBloc(getGroupsUseCase: getIt<GetGroupsUseCase>()),
    );

    getIt.registerFactory<GroupMembersBloc>(
      () => GroupMembersBloc(
        getGroupMembersUseCase: getIt<GetGroupMembersUseCase>(),
      ),
    );

    getIt.registerFactory<GroupStatisticsBloc>(
      () => GroupStatisticsBloc(
        getGroupStatisticsUseCase: getIt<GetGroupStatisticsUseCase>(),
      ),
    );
  }
}
