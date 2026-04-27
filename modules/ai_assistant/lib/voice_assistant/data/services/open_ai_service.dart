import 'package:dio/dio.dart';

class OpenAiSpeechService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.openai.com/v1/',
      headers: {
        'Authorization':
            'Bearer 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',
      },
    ),
  );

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
}
