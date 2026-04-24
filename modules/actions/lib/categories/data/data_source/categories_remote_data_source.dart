import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class CategoriesRemoteDataSource {
  const CategoriesRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<List<CategoriesDto>?> getCategories() async {
    final result = await _apiService.get(
      Endpoints.categories,
      parser: ObjectParser(
        CategoriesResponse.fromJson,
      ),
    );

    return result.data;
  }

  Future<List<SubCategoriesDto>?> getSubCategories() async {
    final result = await _apiService.get<SubCategoriesResponse>(
      Endpoints.subCategories,
      parser: ObjectParser(
        SubCategoriesResponse.fromJson,
      ),
    );

    return result.data;
  }
}
