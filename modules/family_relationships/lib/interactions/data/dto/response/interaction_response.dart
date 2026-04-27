import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'interaction_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class InteractionResponse extends BaseResponse<InteractionDto> {
  InteractionResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory InteractionResponse.fromJson(Map<String, dynamic> json) =>
      _$InteractionResponseFromJson(json);
}
