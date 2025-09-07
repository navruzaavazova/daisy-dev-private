import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class CategoriesResponseDto {
  const CategoriesResponseDto({
    required this.id,
    required this.name,
    required this.slug,

  });
  factory CategoriesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseDtoFromJson(json);

      final int id;
      final String name;
      final String slug;
}