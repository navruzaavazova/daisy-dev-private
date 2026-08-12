import 'dart:convert';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';

/// Bounded so a heavy account cannot inflate the prompt without limit.
const _maxPromptItems = 12;

/// Turns a [SummarySnapshot] into one warm, varied sentence whose record
/// references are bound to real, openable records.
///
/// Routes through the backend AI **bridge** (`/ai/complete`, operation
/// `daisy_home_summary`) — the prompt + schema now live server-side; the client
/// only sends the summary payload as `input` and parses the returned JSON.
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
  const HomeSummaryGenerator({required AiBridgeService bridge})
      : _bridge = bridge;

  final AiBridgeService _bridge;

  static const _operation = 'daisy_home_summary';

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

    final raw = await _bridge.complete(
      operation: _operation,
      input: jsonEncode(_payload(items, name, bucket, now)),
    );
    if (raw.trim().isEmpty) return null;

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
