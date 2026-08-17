import 'package:account/account.dart';
import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:auth/auth.dart';
import 'package:calendars/calendar/di/calendar_di_module.dart';
import 'package:calendars/calendars.dart' show AppleCalendarService;
import 'package:common_base/common_base.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:main/main.dart';
import 'package:navigation/navigation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:subscription/subscription.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:tokens/tokens.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'crashlytics_crash_reporter.dart';

class CoreDiModule extends BaseDiModule {
  @override
  void initModule(GetIt getIt) {
    getIt.registerLazySingleton<AppRouter>(
      () => AppRouter(),
    );

    getIt.registerLazySingleton<Talker>(
      () => Talker(
        settings: TalkerSettings(
          enabled: kDebugMode,
        ),
      ),
    );

    getIt.registerFactory<Dio>(
      () {
        final String baseUrl = switch (AppFlavor.flavor ?? Flavor.dev) {
          Flavor.dev => Endpoints.testBaseUrl,
          Flavor.prod => Endpoints.prodBaseUrl,
          Flavor.test => Endpoints.testBaseUrl,
        };

        final client = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: Duration(
              minutes: 1,
            ),
            receiveTimeout: Duration(
              minutes: 1,
            ),
          ),
        );

        client.interceptors.addAll([
          TalkerDioLogger(
            talker: getIt<Talker>(),
            settings: TalkerDioLoggerSettings(
              printRequestHeaders: true,
              printResponseHeaders: true,
            ),
          ),
        ]);

        return client;
      },
    );

    getIt.registerLazySingleton<Connectivity>(
      () => Connectivity(),
    );

    getIt.registerLazySingleton<NetworkInfoService>(
      () => NetworkInfoServiceImpl(
        getIt<Connectivity>(),
      ),
    );

    getIt.registerFactory<TokenRemoteDataSource>(
      () => TokenRemoteDataSourceImpl(
        dioClient: getIt<Dio>(),
        tokensStorage: getIt<TokensStorage>(),
      ),
    );

    getIt.registerFactory<TokensStorage>(
      () => TokensStorageImpl(
        getIt<SecureStorage>(),
      ),
    );

    getIt.registerFactory<SecureStorage>(
      () => SecureStorageImpl(),
    );

    // Singleton обязателен: single-flight refresh (_refreshFuture) живёт внутри
    // инстанса. При factory каждый резолв получал бы свой инстанс, и два
    // параллельных refresh отправили бы один refresh-токен дважды — второй
    // словил бы token_not_valid из-за ротации на бэке.
    getIt.registerLazySingleton<TokenRepository>(
      () => TokenRepositoryImpl(
        tokenRemoteDataSource: getIt<TokenRemoteDataSource>(),
        tokenStorage: getIt<TokensStorage>(),
        networkInfoService: getIt<NetworkInfoService>(),
      ),
    );

    getIt.registerLazySingleton<AuthInterceptor>(
      () => AuthInterceptor(
        tokensRepository: getIt<TokenRepository>(),
      ),
    );

    // Announces every successful backend write. Registered before ApiService so
    // the interceptor below can depend on it without construction-order games.
    getIt.registerLazySingleton<MutationSignal>(
      () => MutationSignal(),
    );

    // Источник правды о текущем пользователе: account пушит id после загрузки
    // профиля / null при логауте, subscription (RevenueCat) на него реагирует.
    // Модули друг о друге не знают — оба зависят только от network.
    getIt.registerLazySingleton<UserSessionSignal>(
      () => UserSessionSignal(),
    );

    getIt.registerLazySingleton<MutationInterceptor>(
      () => MutationInterceptor(
        signal: getIt<MutationSignal>(),
      ),
    );

    getIt.registerLazySingleton<CrashReporter>(
      () => CrashlyticsCrashReporter(FirebaseCrashlytics.instance),
    );

    getIt.registerLazySingleton<NetworkErrorHandler>(
      () => NetworkErrorHandlerImpl(
        getIt<TokenRepository>(),
        getIt<Talker>(),
        getIt<CrashReporter>(),
      ),
    );

    getIt.registerLazySingleton<ApiService>(
      () => ApiServiceImpl(
        getIt<Dio>(),
        errorHandler: getIt<NetworkErrorHandler>(),
        interceptors: [
          getIt<AuthInterceptor>(),
          getIt<MutationInterceptor>(),
        ],
      ),
    );

    getIt.registerLazySingleton<LocalStorage>(
      () => LocalStorageImpl(
        preferences: getIt<SharedPreferences>(),
      ),
    );

    getIt.registerSingletonAsync<SharedPreferences>(
      () => SharedPreferences.getInstance(),
    );

    const VoiceAssistantDiModule().initModule(getIt);
    const StatisticsDiModule().initModule(getIt);
    const CategoriesDiModule().initModule(getIt);
    const CalendarDiModule().initModule(getIt);
    // Shared device-calendar sync preference (one target calendar + per-domain
    // enable flags), managed from the Calendar Sync settings screen and read by
    // both the work-task and family-meet-up stores below.
    getIt.registerLazySingleton<CalendarSyncStore>(
      () => CalendarSyncStore(localStorage: getIt<LocalStorage>()),
    );
    getIt.registerLazySingleton<TaskCalendarStore>(
      () => TaskCalendarStore(
        localStorage: getIt<LocalStorage>(),
        syncStore: getIt<CalendarSyncStore>(),
      ),
    );
    getIt.registerLazySingleton<TaskCalendarSyncService>(
      () => TaskCalendarSyncService(
        calendarService: getIt<AppleCalendarService>(),
        store: getIt<TaskCalendarStore>(),
      ),
    );
    // Tasks were previously only registered inside route scopes. The home
    // summary needs GetTasksUseCase at the root, alongside EventsDiModule.
    // Route scopes still push their own TasksDiModule, which shadows this one.
    const TasksDiModule().initModule(getIt);
    const EventsDiModule().initModule(getIt);
    const HomeSummaryDiModule().initModule(getIt);
    // The flower dashboard is the root screen of the logged-in app, so its
    // stack lives at the root scope. It borrows the finance and relaxation
    // stacks, whose own DI modules are screen-scoped — registration there is
    // guarded, and a route scope opening later shadows it.
    const DashboardDiModule().initModule(getIt);
    const AiInsightsDiModule().initModule(getIt);
    const ActivitiesDiModule().initModule(getIt);
    const PushNotificationDiModule().initModule(getIt);
    const ProfileDiModule().initModule(getIt);
    const SignUpFormDiModule().initModule(getIt);
    const VoiceAgeDiModule().initModule(getIt);
    const RevenueCatDiModule().initModule(getIt);
    const AiUsageDiModule().initModule(getIt);
  }
}
