import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

class NotificationsDiModule extends BaseDiModule {
  const NotificationsDiModule();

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

    getIt.registerFactory<GetNotificationsUseCase>(
      () => GetNotificationsUseCase(
        repository: getIt<NotificationsRepository>(),
      ),
    );

    getIt.registerFactory<MarkNotificationReadUseCase>(
      () => MarkNotificationReadUseCase(
        repository: getIt<NotificationsRepository>(),
      ),
    );

    getIt.registerFactory<MarkAllNotificationsReadUseCase>(
      () => MarkAllNotificationsReadUseCase(
        repository: getIt<NotificationsRepository>(),
      ),
    );

    getIt.registerFactory<NotificationsBloc>(
      () => NotificationsBloc(
        getNotificationsUseCase: getIt<GetNotificationsUseCase>(),
        markNotificationReadUseCase: getIt<MarkNotificationReadUseCase>(),
        markAllNotificationsReadUseCase:
            getIt<MarkAllNotificationsReadUseCase>(),
      ),
    );
  }
}
