import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';

/// Deliberately the cheap model. A warm two-sentence greeting does not justify
/// the ~16x cost of the larger one, and the hard parts (urgency, ordering,
/// record identity) are all computed in Dart anyway.
const kHomeSummaryModel = 'gpt-4o-mini';

/// Bounded so a heavy account cannot inflate the prompt without limit.
const _maxPromptItems = 12;

/// Turns a [SummarySnapshot] into one warm, varied sentence whose record
/// references are bound to real, openable records.
///
/// Reuses the existing [OpenAiSpeechService.chatJson] — same client, same key,
/// same strict `json_schema` response format as the intent extractor.
///
/// Three invariants make the result safe to render and tap:
///  1. The model never emits a record id. It echoes a `ref` (array index) which
///     we resolve back to the real [SnapshotItem].
///  2. The model never decides urgency. We pass it in to steer phrasing, and
///     colour the rendered phrase from our own value.
///  3. If anything is overdue, the first record the model names must be an
///     overdue one — otherwise its sentence is discarded. Word order cannot be
///     re-sorted the way a list can, so it is enforced by rejection instead.
class HomeSummaryGenerator {
  const HomeSummaryGenerator({
    required OpenAiSpeechService service,
    this.model = kHomeSummaryModel,
  }) : _service = service;

  final OpenAiSpeechService _service;
  final String model;

  static const _schemaName = 'daisy_home_summary';

  /// Returns null when there is nothing worth summarising, or when the model
  /// broke the urgent-first guarantee. Either way the caller falls back to
  /// [deterministicSentence], which is always correct.
  Future<HomeSummaryResult?> generate({
    required SummarySnapshot snapshot,
    required String firstName,
    required DateTime now,
  }) async {
    // `highlights`, not `items`: metric-shaped rows (health) are rendered
    // locally and must never be sent to a third party.
    final items = snapshot.highlights.take(_maxPromptItems).toList(
          growable: false,
        );
    if (items.isEmpty) return null;

    final bucket = timeBucketOf(now);
    final name = firstName.trim().isEmpty ? 'the user' : firstName.trim();

    final raw = await _service.chatJson(
      model: model,
      systemPrompt: _systemPrompt(name, bucket),
      userPrompt: jsonEncode(_payload(items, name, bucket, now)),
      jsonSchema: _schema,
      schemaName: _schemaName,
    );

    final json = jsonDecode(raw) as Map<String, dynamic>;
    return _parse(json, items, snapshot.contentHash, bucket, now);
  }

  /// Only summary-relevant fields leave the device: no timestamps, no record
  /// ids, no health metrics, and contacts by first name only.
  Map<String, dynamic> _payload(
    List<SnapshotItem> items,
    String firstName,
    String bucket,
    DateTime now,
  ) =>
      {
        'firstName': firstName,
        'partOfDay': bucket,
        'items': [
          for (var ref = 0; ref < items.length; ref++)
            {
              'ref': ref,
              'category': items[ref].category.name,
              'kind': items[ref].kind.name,
              'title': items[ref].title,
              'due': relativeLabel(items[ref], now),
              'urgency': items[ref].urgency.name,
            },
        ],
      };

  String _systemPrompt(String firstName, String bucket) => '''
You are Daisy. You are not an assistant and you do not sound like one — you are
a warm, gentle friend of $firstName's who happens to keep track of things.
It is currently the $bucket.

Voice:
- Soft, unhurried, quietly fond. A little playful when it fits.
- Plain, everyday words. Short sentences.
- Never bossy, never a cheerleader, never corporate. Avoid "productivity",
  "stay on top of", "crush it", "let's", and strings of exclamation marks.
- When something has slipped past, say it kindly ("still waiting on", "slipped
  past") rather than alarmingly. Nudge, don't nag.
- You do not have to comment on everything. It is fine to be brief.

Return:
- "greeting": a short, soft hello of one to three words, suited to the $bucket —
  "Morning", "Hey there", "Good evening". It is rendered followed by a comma and
  then the user's name, so it must read naturally before a name. Do NOT include
  the name yourself, and do NOT end it with punctuation. Vary it every time.

- "segments": ONE flowing sentence, split into parts.
  Each part is an object with "text" and "ref".

    * "ref": null -> connecting words that YOU write. All the prose lives here:
                     "You've got ", " coming up in under an hour, and ",
                     " to tackle tomorrow.". Include the timing here.

    * "ref": <n>  -> a placeholder for the item with that ref. Its name is
                     inserted automatically, so set "text" to that item's title
                     exactly and write nothing else in it. Never put connecting
                     words, timing, or punctuation in a ref part.

  Reading every "text" in order, with each ref replaced by its item's title,
  must produce one correct, natural English sentence.

  Use each ref AT MOST ONCE. Refer to timing in relative terms ("in under an
  hour", "tomorrow", "next week"), never as timestamps — each item's "due" field
  already tells you how far off it is, so read it rather than computing dates.

  Mention items whose urgency is "overdue" or "soon" BEFORE anything else. If
  any item is overdue, the FIRST item you name must be an overdue one.

  The sentence MUST begin with a "ref": null part, and two ref parts must never
  sit next to each other — always separate them with connecting words.

Only use the items given. Never invent an item, and never use a ref that is not
in the input.

Worked example. For items:
  [{"ref":0,"title":"Standup","due":"in 2h","urgency":"soon"},
   {"ref":1,"title":"Ship the docs","due":"tomorrow","urgency":"upcoming"}]
return exactly this shape:
{"greeting":"Hey there",
 "segments":[{"text":"You've got ","ref":null},
             {"text":"Standup","ref":0},
             {"text":" in a couple of hours, and then ","ref":null},
             {"text":"Ship the docs","ref":1},
             {"text":" whenever tomorrow suits you.","ref":null}]}''';

  static const Map<String, dynamic> _schema = {
    'type': 'object',
    'additionalProperties': false,
    'required': ['greeting', 'segments'],
    'properties': {
      'greeting': {'type': 'string'},
      'segments': {
        'type': 'array',
        'items': {
          'type': 'object',
          'additionalProperties': false,
          'required': ['text', 'ref'],
          'properties': {
            'text': {'type': 'string'},
            'ref': {
              'type': ['integer', 'null'],
            },
          },
        },
      },
    },
  };

  HomeSummaryResult? _parse(
    Map<String, dynamic> json,
    List<SnapshotItem> items,
    String contentHash,
    String bucket,
    DateTime now,
  ) {
    final raw = (json['segments'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>();

    final segments = <SummarySegment>[];
    final namedOrder = <SnapshotItem>[];
    final seen = <int>{};

    for (final part in raw) {
      final text = (part['text'] as String?) ?? '';
      final ref = part['ref'];

      final isRef = ref is int && ref >= 0 && ref < items.length;
      if (!isRef) {
        // A ref outside the array we handed over is a hallucination. Keep the
        // words, drop the link — plain prose beats a wrong deep-link.
        if (text.isNotEmpty) segments.add(SummarySegment.text(text));
        continue;
      }

      // Naming the same record twice means the model used a ref where prose
      // belonged. The sentence cannot be repaired, so reject it outright.
      if (!seen.add(ref)) return null;

      // The model chooses *where* a record goes; it never chooses the words.
      // That makes it impossible for connective prose to render as a record.
      final item = items[ref];
      namedOrder.add(item);
      segments.add(segmentFor(item));
    }

    if (segments.isEmpty) return null;
    // Prose-only or record-only output is not a sentence.
    if (namedOrder.isEmpty) return null;
    if (!_readsAsSentence(segments)) return null;
    if (!_urgentFirst(items, namedOrder)) return null;

    return HomeSummaryResult(
      greeting: (json['greeting'] as String?)?.trim() ?? greetingFor(now),
      segments: segments,
      sourceHash: contentHash,
      timeBucket: bucket,
      generatedAt: now,
    );
  }

  /// Rejects output that is a list wearing a sentence's clothes.
  ///
  /// Observed on device: the model returned two record parts back-to-back with
  /// no connecting words, so the sentence opened mid-air and read as two bold
  /// titles jammed together. A sentence opens with prose, and records are always
  /// separated by words.
  bool _readsAsSentence(List<SummarySegment> segments) {
    if (segments.first.isRecord) return false;

    for (var index = 1; index < segments.length; index++) {
      if (segments[index].isRecord && segments[index - 1].isRecord) {
        return false;
      }
    }
    return true;
  }

  /// A sentence cannot be re-sorted, so the ordering guarantee is enforced by
  /// rejecting the sentence instead. If nothing is overdue there is nothing to
  /// enforce.
  bool _urgentFirst(List<SnapshotItem> items, List<SnapshotItem> named) {
    final hasOverdue = items.any((item) => item.urgency == SnapUrgency.overdue);
    if (!hasOverdue) return true;
    if (named.isEmpty) return false;

    return named.first.urgency == SnapUrgency.overdue;
  }
}
