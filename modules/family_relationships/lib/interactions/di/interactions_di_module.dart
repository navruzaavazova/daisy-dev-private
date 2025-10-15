import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:network/network.dart';

class InteractionsDiModule extends BaseDiModule {
  const InteractionsDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<InteractionsRemoteDataSource>(
      () => InteractionsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<InteractionsRepository>(
      () => InteractionsRepositoryImpl(
        remoteDataSource: getIt<InteractionsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<CreateInteractionUseCase>(
      () => CreateInteractionUseCase(
        repository: getIt<InteractionsRepository>(),
      ),
    );
    getIt.registerFactory<DeleteInteractionUseCase>(
      () => DeleteInteractionUseCase(
        repository: getIt<InteractionsRepository>(),
      ),
    );
    getIt.registerFactory<GetInteractionUseCase>(
      () => GetInteractionUseCase(
        repository: getIt<InteractionsRepository>(),
      ),
    );
    getIt.registerFactory<EditInteractionUseCase>(
      () => EditInteractionUseCase(
        repository: getIt<InteractionsRepository>(),
      ),
    );


    getIt.registerFactory<GetInteractionsBloc>(
      () => GetInteractionsBloc(
        getInteractionUseCase: getIt<GetInteractionUseCase>(),
      ),
    );
    getIt.registerFactory<CreateInteractionBloc>(
      () => CreateInteractionBloc(
        createInteractionUseCase: getIt<CreateInteractionUseCase>(),
      ),
    );
    getIt.registerFactory<EditDeleteInteractionBloc>(
      () => EditDeleteInteractionBloc(
        editInteractionUseCase: getIt<EditInteractionUseCase>(),
        deleteInteractionUseCase: getIt<DeleteInteractionUseCase>(),
      ),
    );
  }
}
