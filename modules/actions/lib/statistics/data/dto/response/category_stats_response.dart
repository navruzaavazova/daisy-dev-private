import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'category_stats_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CategoryStatsResponse extends BaseResponse<List<CategoryStatsDto>> {
  CategoryStatsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory CategoryStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryStatsResponseFromJson(json);
}
