import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/intent/intent_result.dart';

// Resolves a free-text transcript into a typed IntentResult — which category
// it belongs to and any fields the LLM could parse out of the sentence.
//
// The real implementation makes one OpenAI call with structured output.
// MockIntentExtractor routes into the social flow so the listening → flowing
// transition can be exercised without network.
abstract class IntentExtractor {
  /// [expected] — категория, уже известная из точки входа (микрофон на экране
  /// конкретной категории). Когда она задана, классифицировать нечего:
  /// реализация только извлекает поля для этой категории. `null` — обычный
  /// путь с угадыванием категории (микрофон на главном экране).
  Future<IntentResult> extract(String transcript, {CategoryId? expected});
}

class MockIntentExtractor implements IntentExtractor {
  const MockIntentExtractor();

  @override
  // [expected] сознательно игнорируется: мок нужен, чтобы прогонять переход
  // listening → flowing без сети, и всегда отдаёт один и тот же social-интент.
  Future<IntentResult> extract(String transcript, {CategoryId? expected}) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    // Only non-preseeding HINTS are set — the spoken category and a
    // contact-search prefill. Never a date/time/title: fabricating those from
    // speech silently mis-sets the user's fields (the "always tomorrow" class
    // of bug). The user fills the real values through the flow's steps.
    return const SocialIntent(
      subcategory: 'family',
      rawContactName: 'Amanda',
    );
  }
}
