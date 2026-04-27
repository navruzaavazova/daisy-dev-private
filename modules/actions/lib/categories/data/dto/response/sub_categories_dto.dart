import 'package:freezed_annotation/freezed_annotation.dart';

part 'sub_categories_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SubCategoriesDto {
  const SubCategoriesDto({
    required this.category,
    required this.name,
  });
  factory SubCategoriesDto.fromJson(Map<String, dynamic> json) => _$SubCategoriesDtoFromJson(json);

  final int category;
  final String name;
}
