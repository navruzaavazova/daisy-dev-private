/// Leisure sub-category offered as a chip on the relax flow's summary step.
///
/// [id] is what `POST /api/v1/activities/` expects in `sub_category`; [name] is
/// the display label (matches `sub_category_display` on the read model).
class RelaxSubcategory {
  const RelaxSubcategory({
    required this.id,
    required this.category,
    required this.name,
  });

  final int id;

  /// Parent category id — used to keep only the leisure ones.
  final int category;

  final String name;
}

/// Leisure & Recreation. Duplicated from `ActivityFilter.categoryId` in
/// leisure_relaxation, which flow_engine cannot depend on.
const int kRelaxCategoryId = 9;
