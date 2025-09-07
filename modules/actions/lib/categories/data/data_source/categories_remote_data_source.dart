import 'package:actions/actions.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class CategoriesRemoteDataSource {
  const CategoriesRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<List<CategoriesResponseDto>> getCategories() async {
    return _apiService.get(
      Endpoints.categories,
      parser: ListParser(
        CategoriesResponseDto.fromJson,
      ),
    );
  }

  Future<List<SubCategoriesResponseDto>> getSubCategories() async {
    return _apiService.get(
      Endpoints.subCategories,
      parser: ListParser(
        SubCategoriesResponseDto.fromJson,
      ),
    );
  }
}
