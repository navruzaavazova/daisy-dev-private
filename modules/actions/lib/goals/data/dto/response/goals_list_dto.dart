import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'goals_list_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoalsListDto {
  const GoalsListDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory GoalsListDto.fromJson(Map<String, dynamic> json) => _$GoalsListDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<GoalDto> results;
}
