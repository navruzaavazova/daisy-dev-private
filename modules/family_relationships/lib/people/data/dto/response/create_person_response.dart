import 'package:family_relationships/people/data/dto/response/person_dto.dart';

/// Response for `POST /relationships/people/`.
///
/// `data` is the created person object. Hand-parsed (no codegen) — tolerant of
/// `data` being absent/null so a 2xx with an empty body still maps cleanly.
class CreatePersonResponse {
  const CreatePersonResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CreatePersonResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return CreatePersonResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      data: rawData is Map<String, dynamic>
          ? PersonDto.fromJson(rawData)
          : null,
    );
  }

  final bool success;
  final String? message;
  final PersonDto? data;
}
