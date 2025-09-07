import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'goals_list_response_dto.g.dart';
@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class GoalsListResponseDto {
  const GoalsListResponseDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory GoalsListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GoalsListResponseDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<GoalResponseDto> results;
}
