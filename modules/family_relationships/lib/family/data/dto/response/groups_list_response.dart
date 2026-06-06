import 'package:family_relationships/family/data/dto/response/group_dto.dart';

/// Response for `GET /relationships/groups/`.
///
/// Hand-parsed (no codegen). The paginated payload lives under `data`:
/// `{ count, next, previous, results: [...] }`.
class GroupsListResponse {
  const GroupsListResponse({
    required this.success,
    required this.message,
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory GroupsListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    final rawResults = map['results'];

    return GroupsListResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      count: map['count'] as int? ?? 0,
      next: map['next'] as String?,
      previous: map['previous'] as String?,
      results: rawResults is List
          ? rawResults
              .whereType<Map<String, dynamic>>()
              .map(GroupDto.fromJson)
              .toList()
          : const [],
    );
  }

  final bool success;
  final String? message;
  final int count;
  final String? next;
  final String? previous;
  final List<GroupDto> results;
}
