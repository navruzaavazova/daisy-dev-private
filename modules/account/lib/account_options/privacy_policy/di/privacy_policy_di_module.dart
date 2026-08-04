import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class PrivacyPolicyDiModule extends BaseDiModule {
  const PrivacyPolicyDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<PrivacyDocumentRemoteDataSource>(
      () => PrivacyDocumentRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<PrivacyDocumentRepository>(
      () => PrivacyDocumentRepositoryImpl(
        remoteDataSource: getIt<PrivacyDocumentRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetPrivacyDocumentUseCase>(
      () => GetPrivacyDocumentUseCase(
        repository: getIt<PrivacyDocumentRepository>(),
      ),
    );

    getIt.registerFactory<PrivacyPolicyBloc>(
      () => PrivacyPolicyBloc(
        getPrivacyDocumentUseCase: getIt<GetPrivacyDocumentUseCase>(),
      ),
    );
  }
}
