import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/subcategories/data/relax_subcategories_remote_data_source.dart';
import 'package:flow_engine/features/relax/subcategories/data/relax_subcategories_repository_impl.dart';
import 'package:flow_engine/features/relax/subcategories/domain/repository/relax_subcategories_repository.dart';
import 'package:flow_engine/features/relax/subcategories/domain/use_case/get_relax_subcategories_use_case.dart';
import 'package:network/network.dart';

/// Registers the sub-categories data → domain stack. The
/// [RelaxSubcategoriesCubit] is created inline by the relax summary step from
/// the use case, so it isn't registered here.
class RelaxSubcategoriesDiModule extends BaseDiModule {
  const RelaxSubcategoriesDiModule();

  @override
  void initModule(GetIt getIt) {
    if (getIt.isRegistered<GetRelaxSubcategoriesUseCase>()) return;

    getIt
      ..registerFactory<RelaxSubcategoriesRemoteDataSource>(
        () => RelaxSubcategoriesRemoteDataSource(
          apiService: getIt<ApiService>(),
        ),
      )
      ..registerFactory<RelaxSubcategoriesRepository>(
        () => RelaxSubcategoriesRepositoryImpl(
          remoteDataSource: getIt<RelaxSubcategoriesRemoteDataSource>(),
        ),
      )
      ..registerFactory<GetRelaxSubcategoriesUseCase>(
        () => GetRelaxSubcategoriesUseCase(
          repository: getIt<RelaxSubcategoriesRepository>(),
        ),
      );
  }
}
