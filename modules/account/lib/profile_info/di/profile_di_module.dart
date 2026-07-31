import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class ProfileDiModule extends BaseDiModule {
  const ProfileDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<ProfileLocalDataSource>(
      () => ProfileLocalDataSource(
        localStorage: getIt<LocalStorage>(),
      ),
    );

    getIt.registerFactory<ProfileRepository>(
      () => ProfileRepositoryImpl(
        remoteDataSource: getIt<ProfileRemoteDataSource>(),
        localDataSource: getIt<ProfileLocalDataSource>(),
        userSessionSignal: getIt<UserSessionSignal>(),
      ),
    );

    getIt.registerFactory<GetProfileInfoUseCase>(
      () => GetProfileInfoUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );

    getIt.registerFactory<GetCachedProfileUseCase>(
      () => GetCachedProfileUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );

    getIt.registerFactory<EditProfileUseCase>(
      () => EditProfileUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );

    getIt.registerFactory<EditProfileBloc>(
      () => EditProfileBloc(
        editProfileUseCase: getIt<EditProfileUseCase>(),
      ),
    );

    getIt.registerFactory<GetProfileInfoBloc>(
      () => GetProfileInfoBloc(
        getProfileInfoUseCase: getIt<GetProfileInfoUseCase>(),
        getCachedProfileUseCase: getIt<GetCachedProfileUseCase>(),
      ),
    );
  }
}
