import 'package:common_base/endpoints.dart';
import 'package:flow_engine/features/relax/subcategories/data/relax_subcategories_response.dart';
import 'package:network/network.dart';

class RelaxSubcategoriesRemoteDataSource {
  const RelaxSubcategoriesRemoteDataSource({required ApiService apiService}) : _apiService = apiService;

  final ApiService _apiService;

  /// `GET /api/v1/sub-categories/` — every sub-category, all categories.
  Future<RelaxSubcategoriesResponse> getSubcategories() async {
    return _apiService.get(
      Endpoints.subCategories,
      parser: ObjectParser(RelaxSubcategoriesResponse.fromJson),
    );
  }
}
