import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// A bounded, latest-wins view of what the user has going on.
///
/// This deliberately replaces (rather than appends to) any previous snapshot.
/// The backend is the source of truth, so re-projecting current state is what
/// makes edits and deletes disappear correctly — an append-only log would drift.
class SummarySnapshot {
  const SummarySnapshot({
    required this.generatedAt,
    required this.windowStart,
    required this.windowEnd,
    required this.items,
    required this.contentHash,
    this.isDegraded = false,
  });

  /// At least one source failed to load.
  ///
  /// Without this, "you have nothing on" and "we could not reach the server"
  /// produce the same empty [items] — and the summary cheerfully tells the user
  /// their day is clear while their overdue task sits invisible. A degraded
  /// snapshot is never persisted and never summarised by the model.
  final bool isDegraded;

  final DateTime generatedAt;
  final DateTime windowStart;
  final DateTime windowEnd;

  /// Already ordered urgent-first, then by soonest due.
  final List<SnapshotItem> items;

  /// Stable fingerprint of [items]. Used to decide whether anything
  /// *meaningful* changed, so an expensive regeneration can be skipped.
  final String contentHash;

  bool get isEmpty => items.isEmpty;

  /// Event-shaped items: the things that can be phrased, ranked, and opened.
  /// This — not [items] — is what the model sees and what the summary lists.
  ///
  /// The category gate is re-applied here because [items] may have come from a
  /// snapshot cached by an older build, before a category was switched off.
  List<SnapshotItem> get highlights => items
      .where((item) =>
          item.kind != SnapItemKind.metric && item.category.isSummarised)
      .toList(growable: false);

  /// Metric-shaped items (steps, calories…). Rendered deterministically as
  /// tiles and never sent to OpenAI.
  List<SnapshotItem> get metrics => items
      .where((item) =>
          item.kind == SnapItemKind.metric && item.category.isSummarised)
      .toList(growable: false);

  List<SnapshotItem> get urgentItems =>
      items.where((item) => item.urgency.isUrgent).toList(growable: false);

  /// Note there is no `isDegraded` here: only complete snapshots are ever
  /// written, so anything read back is by definition complete.
  Map<String, dynamic> toJson() => {
        'generatedAt': generatedAt.toIso8601String(),
        'windowStart': windowStart.toIso8601String(),
        'windowEnd': windowEnd.toIso8601String(),
        'contentHash': contentHash,
        'items': items.map((item) => item.toJson()).toList(),
      };

  factory SummarySnapshot.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(SnapshotItem.fromJson)
        .toList(growable: false);

    return SummarySnapshot(
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      windowStart: DateTime.parse(json['windowStart'] as String),
      windowEnd: DateTime.parse(json['windowEnd'] as String),
      contentHash: (json['contentHash'] as String?) ?? '',
      items: rawItems,
    );
  }
}

/// Fingerprints the summary-relevant fields of [items].
///
/// Only fields that should *trigger* a re-summary are included. Metrics are
/// excluded outright: a step count ticks up all day and would invalidate the
/// cache every few minutes, forcing a regeneration that says nothing new.
String contentHashOf(List<SnapshotItem> items) {
  final canonical = items
      .where((item) => item.kind != SnapItemKind.metric)
      .map((item) => [
            item.recordId ?? '-',
            item.kind.name,
            item.title,
            item.status ?? '-',
            item.start?.toIso8601String() ?? '-',
            item.end?.toIso8601String() ?? '-',
            item.urgency.name,
          ].join('|'))
      .join('\n');

  return _fnv1a32(canonical);
}

/// FNV-1a (32-bit). Chosen over `String.hashCode` because the hash is persisted
/// and compared across app launches, and `hashCode` is not guaranteed stable
/// between runs. Masked to 32 bits so the result is identical on every platform.
String _fnv1a32(String input) {
  const offsetBasis = 0x811c9dc5;
  const prime = 0x01000193;

  var hash = offsetBasis;
  for (final unit in input.codeUnits) {
    hash ^= unit;
    hash = (hash * prime) & 0xFFFFFFFF;
  }
  return hash.toRadixString(16).padLeft(8, '0');
}
