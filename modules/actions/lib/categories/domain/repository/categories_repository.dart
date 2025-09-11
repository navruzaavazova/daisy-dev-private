import 'package:actions/actions.dart';

abstract interface class CategoriesRepository {
  Future<List<SubCategory>> getSubCategories();
}
