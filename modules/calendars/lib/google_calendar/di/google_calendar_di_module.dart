import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class GoogleCalendarDiModule extends BaseDiModule {
  const GoogleCalendarDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<GoogleCalendarLocalDataSource>(
      () => GoogleCalendarLocalDataSource(localStorage: getIt<LocalStorage>()),
    );

    getIt.registerFactory<GoogleCalendarRemoteDataSource>(
      () => GoogleCalendarRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<GoogleAuthService>(
      () => GoogleAuthService(crashReporter: getIt<CrashReporter>()),
    );

    getIt.registerFactory<GoogleCalendarRepository>(
      () => GoogleCalendarRepositoryImpl(
        local: getIt<GoogleCalendarLocalDataSource>(),
        remote: getIt<GoogleCalendarRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetGoogleCalendarsUseCase>(
      () => GetGoogleCalendarsUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );

    getIt.registerFactory<GoogleCalendarImportEventsUseCase>(
      () => GoogleCalendarImportEventsUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<IsGoogleCalendarAuthorizedUseCase>(
      () => IsGoogleCalendarAuthorizedUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<SendAuthCodeUseCase>(
      () => SendAuthCodeUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<SyncGoogleCalendarUseCase>(
      () => SyncGoogleCalendarUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<UnsyncGoogleCalendarUseCase>(
      () => UnsyncGoogleCalendarUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<SaveGoogleCalendarUseCase>(
      () => SaveGoogleCalendarUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<GetGoogleCalendarUseCase>(
      () => GetGoogleCalendarUseCase(
        repository: getIt<GoogleCalendarRepository>(),
      ),
    );
    getIt.registerFactory<GoogleAuthBloc>(
      () => GoogleAuthBloc(
        authorizedUseCase: getIt<IsGoogleCalendarAuthorizedUseCase>(),
        sendAuthCodeUseCase: getIt<SendAuthCodeUseCase>(),
      ),
    );
    getIt.registerFactory<GoogleCalendarsBloc>(
      () => GoogleCalendarsBloc(
        getGoogleCalendarsUseCase: getIt<GetGoogleCalendarsUseCase>(),
      ),
    );
    getIt.registerFactory<GoogleCalendarSyncBloc>(
      () => GoogleCalendarSyncBloc(
        saveCalendarUseCase: getIt<SaveGoogleCalendarUseCase>(),
        getGoogleCalendarUseCase: getIt<GetGoogleCalendarUseCase>(),
        syncGoogleCalendarUseCase: getIt<SyncGoogleCalendarUseCase>(),
        unsyncGoogleCalendarUseCase: getIt<UnsyncGoogleCalendarUseCase>(),
      ),
    );
  }
}
