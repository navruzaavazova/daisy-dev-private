import 'package:flow_engine/intent/intent_result.dart';
import 'package:flutter/material.dart' show TimeOfDay;

// Resolves a free-text transcript into a typed IntentResult — which category
// it belongs to and any fields the LLM could parse out of the sentence.
//
// The real implementation makes one OpenAI call with structured output.
// MockIntentExtractor returns a hardcoded SocialIntent so the listening →
// flowing transition can be exercised end-to-end without network.
abstract class IntentExtractor {
  Future<IntentResult> extract(String transcript);
}

class MockIntentExtractor implements IntentExtractor {
  const MockIntentExtractor();

  @override
  Future<IntentResult> extract(String transcript) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return SocialIntent(
      subcategory: 'family',
      rawContactName: 'Amanda',
      date: DateTime(tomorrow.year, tomorrow.month, tomorrow.day),
      time: const TimeOfDay(hour: 18, minute: 0),
      location: 'coffeeshop',
    );
  }
}
