import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';

abstract interface class RelaxSubcategoriesRepository {
  /// Fetches every sub-category the backend knows about, unfiltered — the
  /// leisure-only cut happens in the cubit.
  Future<List<RelaxSubcategory>> getSubcategories();
}
