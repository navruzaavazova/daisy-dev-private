import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

/// Client for the backend **AI bridge** — the sync proxy that replaces our
/// direct OpenAI calls. The backend transcribes / runs *its* prompt against
/// OpenAI and returns the raw output; it does not classify or write to the DB.
///
/// Two operations, mapping 1:1 onto the old `OpenAiSpeechService`:
///   * [transcribe]  — audio file -> text (`/ai/transcribe`)
///   * [complete]    — operation + input (+ context) -> JSON string (`/ai/complete`)
///
/// The backend owns the prompts; the client only names an `operation` and
/// supplies the input + any per-call context (e.g. device-local date/time).
/// See docs/ai-backend-migration-guide.md.
class AiBridgeService {
  const AiBridgeService({required ApiService apiService}) : _api = apiService;

  final ApiService _api;

  /// `POST /ai/transcribe` (multipart) -> `{ data: { text } }`.
  /// [hint] is an optional Whisper bias prompt (e.g. onboarding age).
  Future<String> transcribe(String audioPath, {String? hint}) async {
    // Explicit filename + content-type so the backend (and OpenAI behind it) can
    // detect the format. The recorder produces AAC-LC `.m4a`; without this Dio
    // may send `application/octet-stream`, which trips format detection.
    final form = FormData.fromMap({
      'audio': await MultipartFile.fromFile(
        audioPath,
        filename: 'audio.m4a',
        contentType: DioMediaType('audio', 'mp4'),
      ),
      if (hint != null) 'prompt': hint,
    });
    final body = await _api.postObject<Map<String, dynamic>>(
      Endpoints.aiTranscribe,
      body: form,
      parser: ObjectParser<Map<String, dynamic>>((json) => json),
    );
    final data = body['data'] as Map<String, dynamic>?;
    return (data?['text'] ?? '').toString();
  }

  /// `POST /ai/complete` -> `{ data: { content } }`. Returns the raw JSON string
  /// the model produced for [operation]; the caller parses it against the
  /// schema it expects. [context] carries per-call values the prompt needs
  /// (e.g. `{ today, now }`) — send device-local values.
  Future<String> complete({
    required String operation,
    required String input,
    Map<String, dynamic>? context,
  }) async {
    final body = await _api.post<Map<String, dynamic>>(
      Endpoints.aiComplete,
      body: {
        'operation': operation,
        'input': input,
        if (context != null) 'context': context,
      },
      parser: ObjectParser<Map<String, dynamic>>((json) => json),
    );
    final data = body['data'] as Map<String, dynamic>?;
    return (data?['content'] ?? '').toString();
  }
}
