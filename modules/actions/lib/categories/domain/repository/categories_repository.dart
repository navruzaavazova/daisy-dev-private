import 'package:actions/actions.dart';

abstract interface class CategoriesRepository {
  Future<List<Category>> getCategories();
  Future<List<SubCategory>> getSubCategories();
}
