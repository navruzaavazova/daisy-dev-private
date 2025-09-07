import 'package:freezed_annotation/freezed_annotation.dart';

part 'sub_categories_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class SubCategoriesResponseDto {
  const SubCategoriesResponseDto({
    required this.category,
    required this.name,

  });
  factory SubCategoriesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SubCategoriesResponseDtoFromJson(json);

      final int category;
      final String name;
}