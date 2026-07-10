import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// One piece of the summary sentence.
///
/// A segment is either connective prose ("You've got ", " and ") or a reference
/// to a real record ("a fun gathering") that renders bold, icon-prefixed and
/// tappable. Splitting the sentence this way — rather than templating a string
/// and parsing it back — means a malformed model response is impossible: the
/// strict schema guarantees the shape, and an unusable `ref` simply degrades
/// into ordinary words.
class SummarySegment {
  /// Connective prose. Never tappable.
  const SummarySegment.text(this.text)
      : kind = null,
        urgency = SnapUrgency.none,
        nav = NavTargetKind.none,
        recordId = null,
        subtitle = null;

  /// A phrase naming a real record, resolved from the model's `ref`.
  const SummarySegment.item({
    required this.text,
    required this.kind,
    required this.urgency,
    required this.nav,
    this.recordId,
    this.subtitle,
  });

  final String text;

  /// Null for prose. Drives which inline icon precedes the phrase.
  final SnapItemKind? kind;

  /// Our urgency, computed in Dart. Colours the phrase; never the model's call.
  final SnapUrgency urgency;

  final NavTargetKind nav;
  final int? recordId;

  /// Person's display name, required by the person-detail route.
  final String? subtitle;

  bool get isRecord => kind != null;

  Map<String, dynamic> toJson() => {
        'text': text,
        'kind': kind?.name,
        'urgency': urgency.name,
        'nav': nav.name,
        'recordId': recordId,
        'subtitle': subtitle,
      };

  factory SummarySegment.fromJson(Map<String, dynamic> json) {
    final kindName = json['kind'] as String?;
    final text = (json['text'] as String?) ?? '';
    if (kindName == null) return SummarySegment.text(text);

    return SummarySegment.item(
      text: text,
      kind: SnapItemKind.values.firstWhere(
        (value) => value.name == kindName,
        orElse: () => SnapItemKind.event,
      ),
      urgency: SnapUrgency.values.firstWhere(
        (value) => value.name == json['urgency'],
        orElse: () => SnapUrgency.none,
      ),
      nav: NavTargetKind.values.firstWhere(
        (value) => value.name == json['nav'],
        orElse: () => NavTargetKind.none,
      ),
      recordId: json['recordId'] as int?,
      subtitle: json['subtitle'] as String?,
    );
  }
}

/// The model's contribution: a varied greeting and one flowing sentence whose
/// record references are bound to real, openable records.
class HomeSummaryResult {
  const HomeSummaryResult({
    required this.greeting,
    required this.segments,
    required this.sourceHash,
    required this.timeBucket,
    required this.generatedAt,
  });

  /// A short greeting WITHOUT the user's name — home renders the name (and the
  /// avatar) itself, so the model must not duplicate it.
  final String greeting;

  /// The sentence, in order.
  final List<SummarySegment> segments;

  /// The [SummarySnapshot.contentHash] this was generated from. If the current
  /// snapshot's hash differs, this sentence describes data the user no longer
  /// has.
  final String sourceHash;

  final String timeBucket;
  final DateTime generatedAt;

  /// Bumped whenever the shape or the *rules* behind [segments] change.
  ///
  /// A cached result is only ever replayed, never re-derived, so a rule change
  /// (e.g. "the model no longer chooses the bold text") would otherwise keep
  /// rendering under the old rules until the content hash happened to move.
  /// The store discards anything stamped with a different version, forcing one
  /// regeneration on upgrade.
  ///
  /// v2: the model stopped choosing the bold text (it names a ref; we insert
  ///     the record's own title).
  /// v3: the sentence must open with prose and never place two records
  ///     back-to-back.
  /// v4: Daisy's voice — softer and friendlier, no longer an assistant. Copy is
  ///     baked into the cached sentence, so the old tone would otherwise linger
  ///     until the underlying data happened to change.
  static const schemaVersion = 4;

  /// Only trustworthy while it still describes the snapshot on screen — and
  /// while it actually says something.
  ///
  /// The empty check also rescues a result cached by an older build whose shape
  /// no longer parses: it would otherwise render a blank sentence *and* suppress
  /// the regeneration that would fix it.
  bool matches(String contentHash, String bucket) =>
      segments.isNotEmpty && sourceHash == contentHash && timeBucket == bucket;

  Map<String, dynamic> toJson() => {
        'schemaVersion': schemaVersion,
        'greeting': greeting,
        'sourceHash': sourceHash,
        'timeBucket': timeBucket,
        'generatedAt': generatedAt.toIso8601String(),
        'segments': segments.map((segment) => segment.toJson()).toList(),
      };

  /// Whether a decoded blob was written by this build's rules.
  static bool isCurrentSchema(Map<String, dynamic> json) =>
      json['schemaVersion'] == schemaVersion;

  factory HomeSummaryResult.fromJson(Map<String, dynamic> json) =>
      HomeSummaryResult(
        greeting: (json['greeting'] as String?) ?? '',
        sourceHash: (json['sourceHash'] as String?) ?? '',
        timeBucket: (json['timeBucket'] as String?) ?? '',
        generatedAt: DateTime.parse(json['generatedAt'] as String),
        segments: (json['segments'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(SummarySegment.fromJson)
            .toList(growable: false),
      );
}
