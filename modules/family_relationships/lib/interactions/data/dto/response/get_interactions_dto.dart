import 'package:family_relationships/family_relationships.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_interactions_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GetInteractionsDto {
  const GetInteractionsDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory GetInteractionsDto.fromJson(Map<String, dynamic> json) => _$GetInteractionsDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<InteractionDto> results;
}
