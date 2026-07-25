/// Фильтр списка активностей досуга.
///
/// Значения соответствуют `sub_category_display`, который приходит с бэка
/// внутри категории Leisure & Recreation ([ActivityFilter.categoryId]).
/// Фильтрация клиентская: API умеет резать только по категории.
enum ActivityFilter {
  all(null),
  reading('Reading'),
  entertainment('Entertainment'),
  hobbies('Hobbies'),
  gaming('Gaming'),
  travel('Travel');

  const ActivityFilter(this.subCategory);

  /// `null` у [ActivityFilter.all] — ничего не фильтруем.
  final String? subCategory;

  /// Leisure & Recreation.
  static const int categoryId = 9;

  bool matches(String? subCategoryDisplay) {
    final expected = subCategory;
    if (expected == null) return true;
    return subCategoryDisplay?.trim().toLowerCase() == expected.toLowerCase();
  }
}
