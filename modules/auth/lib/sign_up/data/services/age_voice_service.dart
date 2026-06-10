import 'dart:convert';

import 'package:dio/dio.dart';

/// Lightweight OpenAI client scoped to the onboarding age screen.
///
/// Deliberately separate from the backend `ApiService` (network module): it
/// talks directly to `api.openai.com` with its own Dio so the auth feature
/// stays self-contained and doesn't pull in `ai_assistant` / `flow_engine`.
///
/// Two steps, both tuned for reliability (first impression must not misfire):
///   1. [transcribe]  — audio → raw text via Whisper (`gpt-4o-transcribe`).
///   2. [extractAge]  — raw text → integer age via a strict JSON-schema chat
///      call, so "fifty two" / "мне 52" / "I'm fifty-two" all collapse to `52`.
class AgeVoiceService {
  AgeVoiceService({required String apiKey})
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://api.openai.com/v1/',
            headers: {'Authorization': 'Bearer $apiKey'},
          ),
        );

  final Dio _dio;

  // Plausible human age bounds — anything outside is treated as "not an age".
  static const _minAge = 1;
  static const _maxAge = 120;

  Future<String> transcribe(String path) async {
    final form = FormData.fromMap({
      'file': await MultipartFile.fromFile(path),
      'model': 'gpt-4o-transcribe',
      'response_format': 'text',
      // Bias the model toward a bare number for the age utterance.
      'prompt': 'The user says their age as a number.',
    });

    try {
      final response = await _dio.post<dynamic>(
        'audio/transcriptions',
        data: form,
      );
      return response.data.toString();
    } on DioException catch (e) {
      throw Exception('OpenAI transcribe ${_errorDetail(e)}');
    }
  }

  String _errorDetail(DioException e) {
    final body = e.response?.data;
    final detail = body is Map
        ? (body['error']?['message'] ?? body.toString())
        : body?.toString() ?? e.message ?? 'unknown';
    return '${e.response?.statusCode ?? ''}: $detail';
  }

  /// Returns the age as an integer, or `null` if the transcript contains no
  /// recognizable age.
  Future<int?> extractAge(String transcript) async {
    final cleaned = transcript.trim();
    if (cleaned.isEmpty) return null;

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        'chat/completions',
        data: {
          'model': 'gpt-4o-mini',
          'messages': [
            {
              'role': 'system',
              'content':
                  "Extract the person's age as an integer from the text. "
                      'Spoken or written number words must be converted to '
                      'digits (e.g. "fifty two" -> 52). If no age is stated, '
                      'return null.',
            },
            {'role': 'user', 'content': cleaned},
          ],
          'response_format': {
            'type': 'json_schema',
            'json_schema': {
              'name': 'age_extraction',
              'strict': true,
              'schema': {
                'type': 'object',
                'additionalProperties': false,
                'properties': {
                  'age': {
                    'type': ['integer', 'null'],
                  },
                },
                'required': ['age'],
              },
            },
          },
        },
      );

      final choices = response.data?['choices'] as List<dynamic>?;
      final content = choices?.first['message']['content'] as String?;
      if (content == null) return null;

      final age = (jsonDecode(content) as Map<String, dynamic>)['age'];
      if (age is! int) return null;
      if (age < _minAge || age > _maxAge) return null;
      return age;
    } on DioException catch (e) {
      throw Exception('OpenAI extractAge ${_errorDetail(e)}');
    }
  }
}
