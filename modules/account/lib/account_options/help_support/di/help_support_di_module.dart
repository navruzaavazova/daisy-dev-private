import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class HelpSupportDiModule extends BaseDiModule {
  const HelpSupportDiModule()
      : super(
          // GetCachedProfileUseCase нужен, чтобы подставить email в форму.
          dependencies: const [
            ProfileDiModule(),
          ],
        );

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<HelpSupportRemoteDataSource>(
      () => HelpSupportRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<HelpSupportRepository>(
      // TODO: убрать мок-ветку, когда бэкенд отдаст /api/v1/support/*.
      // Подробности в data/mock/help_support_mock_repository.dart.
      () => kHelpSupportMockEnabled
          ? const HelpSupportMockRepository()
          : HelpSupportRepositoryImpl(
              remoteDataSource: getIt<HelpSupportRemoteDataSource>(),
            ),
    );

    getIt.registerFactory<GetFaqUseCase>(
      () => GetFaqUseCase(
        repository: getIt<HelpSupportRepository>(),
      ),
    );

    getIt.registerFactory<SendSupportRequestUseCase>(
      () => SendSupportRequestUseCase(
        repository: getIt<HelpSupportRepository>(),
      ),
    );

    getIt.registerFactory<HelpSupportBloc>(
      () => HelpSupportBloc(
        getFaqUseCase: getIt<GetFaqUseCase>(),
        sendSupportRequestUseCase: getIt<SendSupportRequestUseCase>(),
        getCachedProfileUseCase: getIt<GetCachedProfileUseCase>(),
      ),
    );
  }
}
