import 'package:flow_engine/intent/intent_result.dart';
import 'package:flow_engine/services/gpt_extractor_service.dart';
import 'package:flow_engine/services/intent_extractor.dart';
import 'package:flutter_test/flutter_test.dart';

// Guards the "voice never fabricates field values" contract. The mocks used to
// hardcode a date ("tomorrow"), time (18:00), budget (100), etc. and silently
// mis-set whatever the user said. These tests fail if that regresses.
void main() {
  test('MockIntentExtractor never preseeds a date/time/title/notes', () async {
    final intent = await const MockIntentExtractor()
        .extract('meet Amanda for coffee at 6pm tomorrow');

    expect(intent, isA<SocialIntent>());
    final social = intent as SocialIntent;
    expect(social.date, isNull, reason: 'must not fabricate a date');
    expect(social.time, isNull, reason: 'must not fabricate a time');
    expect(social.title, isNull, reason: 'must not fabricate a title');
    expect(social.notes, isNull, reason: 'must not fabricate notes');
  });

  test('per-step GptExtractors default (null stub) fabricates nothing',
      () async {
    // Production installs no extractor, so the null stub is active.
    expect(await GptExtractors.date('tomorrow'), isNull);
    expect(await GptExtractors.time('6pm'), isNull);
    expect(await GptExtractors.timeRange('6 to 7'), isNull);
    expect(await GptExtractors.amount('100 dollars'), isNull);
    expect(await GptExtractors.priority('high'), isNull);
    expect(await GptExtractors.location('a coffee shop'), isNull);
    expect(await GptExtractors.subcategory('family'), isNull);
    expect(await GptExtractors.contact('Amanda'), isNull);
    expect(await GptExtractors.habitName('yoga'), isNull);
  });
}
