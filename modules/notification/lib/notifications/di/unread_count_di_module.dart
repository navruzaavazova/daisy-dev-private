import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

/// Мини-модуль под виджет [UnreadCountBadge]: поднимается в собственном
/// скоупе там, где виджет вставлен, и умирает вместе с ним — счётчик не
/// уезжает в глобальный DI.
class UnreadCountDiModule extends BaseDiModule {
  const UnreadCountDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<NotificationsRemoteDataSource>(
      () => NotificationsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<NotificationsRepository>(
      () => NotificationsRepositoryImpl(
        remoteDataSource: getIt<NotificationsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetUnreadCountUseCase>(
      () => GetUnreadCountUseCase(
        repository: getIt<NotificationsRepository>(),
      ),
    );

    getIt.registerFactory<UnreadCountBloc>(
      () => UnreadCountBloc(
        getUnreadCountUseCase: getIt<GetUnreadCountUseCase>(),
      ),
    );
  }
}
