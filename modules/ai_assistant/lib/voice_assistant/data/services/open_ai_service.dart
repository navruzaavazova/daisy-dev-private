import 'package:dio/dio.dart';

class OpenAiSpeechService {
  // Key is supplied from a build-time --dart-define so it never lands in
  // source. See `secrets.json.example` and the `daisy_ai` launch config.
  OpenAiSpeechService({required String apiKey})
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://api.openai.com/v1/',
            headers: {'Authorization': 'Bearer $apiKey'},
          ),
        );

  final Dio _dio;

  Future<String> transcribe(String path) async {
    final form = FormData.fromMap({
      'file': await MultipartFile.fromFile(path),
      'model': 'gpt-4o-transcribe',
      'response_format': 'text',
    });

    final response = await _dio.post(
      "audio/transcriptions",
      data: form,
    );

    return response.data.toString();
  }

  Future<String> chatJson({
    required String model,
    required String systemPrompt,
    required String userPrompt,
    required Map<String, dynamic> jsonSchema,
    required String schemaName,
  }) async {
    try {
      final response = await _dio.post(
        'chat/completions',
        data: {
          'model': model,
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userPrompt},
          ],
          'response_format': {
            'type': 'json_schema',
            'json_schema': {
              'name': schemaName,
              'strict': true,
              'schema': jsonSchema,
            },
          },
        },
      );

      final choices = response.data['choices'] as List<dynamic>;
      final content = choices.first['message']['content'] as String;
      return content;
    } on DioException catch (e) {
      // Surface OpenAI's actual error body — Dio's default toString swallows
      // the response payload, so callers only see "status code 400".
      final body = e.response?.data;
      final detail = body is Map
          ? (body['error']?['message'] ?? body.toString())
          : body?.toString() ?? e.message ?? 'unknown';
      throw Exception('OpenAI ${e.response?.statusCode ?? ""}: $detail');
    }
  }
}
