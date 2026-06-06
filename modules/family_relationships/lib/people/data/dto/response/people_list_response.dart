import 'package:family_relationships/people/data/dto/response/person_dto.dart';

/// Response for `GET /relationships/people/`.
///
/// Hand-parsed (no codegen). The paginated payload lives under `data`:
/// `{ count, next, previous, results: [...] }`.
class PeopleListResponse {
  const PeopleListResponse({
    required this.success,
    required this.message,
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory PeopleListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    final rawResults = map['results'];

    return PeopleListResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      count: map['count'] as int? ?? 0,
      next: map['next'] as String?,
      previous: map['previous'] as String?,
      results: rawResults is List
          ? rawResults
              .whereType<Map<String, dynamic>>()
              .map(PersonDto.fromJson)
              .toList()
          : const [],
    );
  }

  final bool success;
  final String? message;
  final int count;
  final String? next;
  final String? previous;
  final List<PersonDto> results;

  /// Whether the API reported a following page.
  bool get hasNext => next != null && next!.isNotEmpty;
}
