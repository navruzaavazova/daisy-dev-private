import 'package:actions/actions.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  CategoriesRepositoryImpl(
      {required CategoriesRemoteDataSource categoriesRemoteDataSource})
      : _categoriesRemoteDataSource = categoriesRemoteDataSource;

  final CategoriesRemoteDataSource _categoriesRemoteDataSource;
  @override
  Future<List<Category>> getCategories() async {
    final result = await _categoriesRemoteDataSource.getCategories();
    return result?.toEntities() ?? [];
  }

  @override
  Future<List<SubCategory>> getSubCategories() async {
    final result = await _categoriesRemoteDataSource.getSubCategories();
    return result?.toEntities() ?? [];
  }
}
