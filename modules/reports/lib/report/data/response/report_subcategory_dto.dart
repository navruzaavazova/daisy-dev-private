import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_subcategory_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ReportSubcategoryDto {
  const ReportSubcategoryDto({
    this.subcategoryId,
    this.subcategoryName,
    this.subcategorySlug,
    this.actualHours,
    this.distributionPercentage,
  });

  factory ReportSubcategoryDto.fromJson(Map<String, dynamic> json) =>
      _$ReportSubcategoryDtoFromJson(json);

  final int? subcategoryId;
  final String? subcategoryName;
  final String? subcategorySlug;
  final num? actualHours;
  final num? distributionPercentage;
}
