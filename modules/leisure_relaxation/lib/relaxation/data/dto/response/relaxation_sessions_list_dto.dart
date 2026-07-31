import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

part 'relaxation_sessions_list_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationSessionsListDto {
  const RelaxationSessionsListDto({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  factory RelaxationSessionsListDto.fromJson(Map<String, dynamic> json) => _$RelaxationSessionsListDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<RelaxationSessionDto> results;
}
