import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class OnboardingDiModule extends BaseDiModule {
  const OnboardingDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<DocumentsRemoteDataSource>(
      () => DocumentsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<DocumentsRepository>(
      () => DocumentsRepositoryImpl(
        remoteDataSource: getIt<DocumentsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetDocumentCurrentUseCase>(
      () => GetDocumentCurrentUseCase(
        repository: getIt<DocumentsRepository>(),
      ),
    );

    getIt.registerFactory<SubmitDocumentUseCase>(
      () => SubmitDocumentUseCase(
        repository: getIt<DocumentsRepository>(),
      ),
    );

    getIt.registerFactory<DocumentsBloc>(
      () => DocumentsBloc(
        getDocumentCurrentUseCase: getIt<GetDocumentCurrentUseCase>(),
        submitDocumentUseCase: getIt<SubmitDocumentUseCase>(),
      ),
    );
  }
}
