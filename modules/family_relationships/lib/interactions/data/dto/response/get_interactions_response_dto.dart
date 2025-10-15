import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_interactions_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GetInteractionsResponseDto {
  const GetInteractionsResponseDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory GetInteractionsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GetInteractionsResponseDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<InteractionResponseDto> results;
}
