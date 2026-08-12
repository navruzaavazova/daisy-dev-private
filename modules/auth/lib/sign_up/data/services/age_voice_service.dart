import 'dart:convert';

import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

/// Voice-to-age for onboarding, backed by the app's `ApiService` → the backend
/// AI **bridge** (no direct OpenAI, no API key). Kept inside `auth` — it uses
/// the shared network client, so it still doesn't pull in `ai_assistant` /
/// `flow_engine`. See docs/ai-backend-migration-guide.md (§5.13 daisy_age).
///
/// Two steps, both tuned for reliability (first impression must not misfire):
///   1. [transcribe]  — audio → raw text (`/ai/transcribe`, Whisper bias hint).
///   2. [extractAge]  — raw text → integer age (`/ai/complete`, op `daisy_age`),
///      so "fifty two" / "мне 52" / "I'm fifty-two" all collapse to `52`.
class AgeVoiceService {
  const AgeVoiceService({required ApiService apiService}) : _api = apiService;

  final ApiService _api;

  // Plausible human age bounds — anything outside is treated as "not an age".
  static const _minAge = 1;
  static const _maxAge = 120;

  Future<String> transcribe(String path) async {
    final form = FormData.fromMap({
      'audio': await MultipartFile.fromFile(path),
      // Bias the model toward a bare number for the age utterance.
      'prompt': 'The user says their age as a number.',
    });
    final body = await _api.postObject<Map<String, dynamic>>(
      Endpoints.aiTranscribe,
      body: form,
      parser: ObjectParser<Map<String, dynamic>>((json) => json),
    );
    final data = body['data'] as Map<String, dynamic>?;
    return (data?['text'] ?? '').toString();
  }

  /// Returns the age as an integer, or `null` if the transcript contains no
  /// recognizable age.
  Future<int?> extractAge(String transcript) async {
    final cleaned = transcript.trim();
    if (cleaned.isEmpty) return null;

    final body = await _api.post<Map<String, dynamic>>(
      Endpoints.aiComplete,
      body: {'operation': 'daisy_age', 'input': cleaned},
      parser: ObjectParser<Map<String, dynamic>>((json) => json),
    );
    final data = body['data'] as Map<String, dynamic>?;
    final content = data?['content'] as String?;
    if (content == null || content.trim().isEmpty) return null;

    final age = (jsonDecode(content) as Map<String, dynamic>)['age'];
    if (age is! int) return null;
    if (age < _minAge || age > _maxAge) return null;
    return age;
  }
}
