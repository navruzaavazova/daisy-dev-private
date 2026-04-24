import 'package:actions/actions.dart';

extension SubCategoriesMapper on List<SubCategoriesDto> {
  List<SubCategory> toEntities() {
    return asMap().entries.map((entry) {
      final index = entry.key;
      final dto = entry.value;
      return SubCategory(
        id: index + 1,
        category: dto.category,
        name: dto.name,
      );
    }).toList();
  }
}
