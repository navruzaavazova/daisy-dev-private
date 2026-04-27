import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'sub_category_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SubCategoryStatsResponse extends BaseResponse<List<SubCategoryStatsDto>> {
  SubCategoryStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SubCategoryStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryStatsResponseFromJson(json);
}
