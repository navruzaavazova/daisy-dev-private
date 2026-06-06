import 'package:actions/actions.dart';

extension CategoriesMapper on List<CategoriesDto> {
  List<Category> toEntities() {
    return map(
      (dto) => Category(
        id: dto.id,
        name: dto.name,
        slug: dto.slug,
      ),
    ).toList();
  }
}
