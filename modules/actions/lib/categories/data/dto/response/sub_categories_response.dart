import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'sub_categories_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SubCategoriesResponse extends BaseResponse<List<SubCategoriesDto>> {
  SubCategoriesResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SubCategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$SubCategoriesResponseFromJson(json);
}
