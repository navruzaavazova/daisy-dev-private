import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'categories_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class CategoriesResponse extends BaseResponse<List<CategoriesDto>> {
  CategoriesResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseFromJson(json);
}
