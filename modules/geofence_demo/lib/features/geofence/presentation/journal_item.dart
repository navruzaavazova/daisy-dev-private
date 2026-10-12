import '../domain/geofence_log_entry.dart';
import '../domain/route_completion.dart';

/// One line of the journal: a zone event or a route completion.
sealed class JournalItem {
  DateTime get at;
}

final class ZoneEventItem extends JournalItem {
  ZoneEventItem(this.entry);

  final GeofenceLogEntry entry;

  @override
  DateTime get at => entry.timestamp;
}

final class RouteCompletionItem extends JournalItem {
  RouteCompletionItem(this.completion);

  final RouteCompletion completion;

  /// When the completion became known: the later of exit A / enter B.
  @override
  DateTime get at => completion.arrivedAt.isAfter(completion.departedAt) ? completion.arrivedAt : completion.departedAt;
}

/// Newest first. At equal time a completion goes above the zone event that
/// completed it; otherwise the input order is kept.
List<JournalItem> buildJournal(List<GeofenceLogEntry> entries, List<RouteCompletion> completions) {
  final items = <JournalItem>[
    for (final c in completions) RouteCompletionItem(c),
    for (final e in entries) ZoneEventItem(e),
  ];
  // Index as the last key keeps the sort stable.
  final indexed = items.indexed.toList()
    ..sort((a, b) {
      final byTime = b.$2.at.compareTo(a.$2.at);
      if (byTime != 0) return byTime;
      return a.$1.compareTo(b.$1);
    });
  return [for (final (_, item) in indexed) item];
}
