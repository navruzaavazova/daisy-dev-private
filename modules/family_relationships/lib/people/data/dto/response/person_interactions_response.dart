/// Response for `GET /relationships/interactions/`.
///
/// Hand-parsed (no codegen). Paginated payload under `data.results`.
class PersonInteractionsResponse {
  const PersonInteractionsResponse({
    required this.success,
    required this.message,
    required this.results,
  });

  factory PersonInteractionsResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    final rawList = map['results'];

    return PersonInteractionsResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      results: rawList is List
          ? rawList
              .whereType<Map<String, dynamic>>()
              .map(PersonInteractionItemDto.fromJson)
              .toList()
          : const [],
    );
  }

  final bool success;
  final String? message;
  final List<PersonInteractionItemDto> results;
}

class PersonInteractionItemDto {
  const PersonInteractionItemDto({
    required this.id,
    this.type,
    this.typeDisplay,
    this.title,
    this.description,
    this.location,
    this.occurredAt,
    this.durationMinutes,
  });

  factory PersonInteractionItemDto.fromJson(Map<String, dynamic> json) {
    return PersonInteractionItemDto(
      id: json['id'] as int? ?? 0,
      type: json['interaction_type'] as String?,
      typeDisplay: json['interaction_type_display'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      location: json['location'] as String?,
      occurredAt: json['occurred_at'] as String?,
      durationMinutes: json['duration_minutes'] as int?,
    );
  }

  final int id;
  final String? type;
  final String? typeDisplay;
  final String? title;
  final String? description;
  final String? location;

  /// ISO date/time string of when the interaction happened or is scheduled.
  final String? occurredAt;
  final int? durationMinutes;
}
