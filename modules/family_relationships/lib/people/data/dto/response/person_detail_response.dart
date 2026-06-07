import 'package:family_relationships/people/data/dto/response/person_dto.dart';

/// Response for `GET /relationships/people/{id}/`.
///
/// Hand-parsed (no codegen). The person object is parsed via [PersonDto]; the
/// detail endpoint additionally returns `recent_interactions` (a list of
/// strings).
class PersonDetailResponse {
  const PersonDetailResponse({
    required this.success,
    required this.message,
    required this.person,
    required this.recentInteractions,
  });

  factory PersonDetailResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    final rawRecent = map['recent_interactions'];

    return PersonDetailResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      person: map.isEmpty ? null : PersonDto.fromJson(map),
      recentInteractions: rawRecent is List
          ? rawRecent.whereType<String>().toList()
          : const [],
    );
  }

  final bool success;
  final String? message;
  final PersonDto? person;
  final List<String> recentInteractions;
}
