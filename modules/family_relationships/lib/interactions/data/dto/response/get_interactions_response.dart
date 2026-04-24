import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'get_interactions_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class GetInteractionsResponse extends BaseResponse<GetInteractionsDto> {
  GetInteractionsResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory GetInteractionsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetInteractionsResponseFromJson(json);
}
