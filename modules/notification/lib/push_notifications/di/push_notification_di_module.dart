import 'package:common_base/common_base.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

class PushNotificationDiModule extends BaseDiModule {
  const PushNotificationDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<PushNotificationRemoteDataSource>(
      () => PushNotificationRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );
     getIt.registerFactory<PushNotificationLocalDataSource>(
      () => PushNotificationLocalDataSource(
        localStorage: getIt<LocalStorage>(),
      ),
    );

    getIt.registerFactory<PushNotificationService>(
      () => PushNotificationService(
        localDataSource: getIt<PushNotificationLocalDataSource>(),
        remoteDataSource: getIt<PushNotificationRemoteDataSource>(),
      ),
    );


  }
}
