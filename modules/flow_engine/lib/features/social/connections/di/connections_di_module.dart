import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/connections/data/data_source/connections_remote_data_source.dart';
import 'package:flow_engine/features/social/connections/data/repository/connections_repository_impl.dart';
import 'package:flow_engine/features/social/connections/domain/repository/connections_repository.dart';
import 'package:flow_engine/features/social/connections/domain/use_case/get_connections_use_case.dart';
import 'package:flow_engine/features/social/connections/domain/use_case/get_group_members_use_case.dart';
import 'package:network/network.dart';

/// Registers the connections data → domain stack. The [ConnectionsCubit] is
/// created per contact-step with its `type`, so it's built inline by the widget
/// from the use case rather than registered here (it needs a runtime param).
class ConnectionsDiModule extends BaseDiModule {
  const ConnectionsDiModule();

  @override
  void initModule(GetIt getIt) {
    if (getIt.isRegistered<GetConnectionsUseCase>()) return;

    getIt
      ..registerFactory<ConnectionsRemoteDataSource>(
        () => ConnectionsRemoteDataSource(apiService: getIt<ApiService>()),
      )
      ..registerFactory<ConnectionsRepository>(
        () => ConnectionsRepositoryImpl(
          remoteDataSource: getIt<ConnectionsRemoteDataSource>(),
        ),
      )
      ..registerFactory<GetConnectionsUseCase>(
        () => GetConnectionsUseCase(repository: getIt<ConnectionsRepository>()),
      )
      ..registerFactory<GetGroupMembersUseCase>(
        () => GetGroupMembersUseCase(repository: getIt<ConnectionsRepository>()),
      );
  }
}
