import 'package:flow_engine/features/social/connections/data/dto/connection_dto.dart';

/// Paginated envelope: `{count, next, previous, results}`.
class ConnectionsListDto {
  const ConnectionsListDto({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  factory ConnectionsListDto.fromJson(Map<String, dynamic> json) =>
      ConnectionsListDto(
        count: (json['count'] as num?)?.toInt() ?? 0,
        next: json['next'] as String?,
        previous: json['previous'] as String?,
        results: (json['results'] as List<dynamic>? ?? [])
            .map((e) => ConnectionDto.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  final int count;
  final String? next;
  final String? previous;
  final List<ConnectionDto> results;
}
