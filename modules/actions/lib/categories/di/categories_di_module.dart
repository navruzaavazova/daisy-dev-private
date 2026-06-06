import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class CategoriesDiModule extends BaseDiModule {
  const CategoriesDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<CategoriesRemoteDataSource>(
      () => CategoriesRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<CategoriesRepository>(
      () => CategoriesRepositoryImpl(
        categoriesRemoteDataSource: getIt<CategoriesRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<SubCategoryUseCase>(
      () => SubCategoryUseCase(
        repository: getIt<CategoriesRepository>(),
      ),
    );

    getIt.registerFactory<GetCategoriesUseCase>(
      () => GetCategoriesUseCase(
        repository: getIt<CategoriesRepository>(),
      ),
    );

    getIt.registerFactory<GetSubCategoriesBloc>(
      () => GetSubCategoriesBloc(
        subCategoryUseCase: getIt<SubCategoryUseCase>(),
      ),
    );
  }
}
