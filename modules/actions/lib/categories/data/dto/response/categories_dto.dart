import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CategoriesDto {
  const CategoriesDto({
    required this.id,
    required this.name,
    required this.slug,
  });
  factory CategoriesDto.fromJson(Map<String, dynamic> json) => _$CategoriesDtoFromJson(json);

  final int id;
  final String name;
  final String slug;
}
