import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// Coarse time-of-day bucket.
///
/// Doubles as a cache key: when the bucket rolls over, the greeting is stale
/// even if nothing in the user's data changed, so a regeneration is warranted.
String timeBucketOf(DateTime now) {
  final hour = now.hour;
  if (hour < 12) return 'morning';
  if (hour < 17) return 'afternoon';
  if (hour < 22) return 'evening';
  return 'night';
}

/// Deterministic greeting. Used before the model answers, when it fails, when
/// offline, and when no API key is configured — home never regresses to a mock.
String greetingFor(DateTime now) => switch (timeBucketOf(now)) {
      'morning' => 'Good morning',
      'afternoon' => 'Good afternoon',
      'evening' => 'Good evening',
      _ => 'Good night',
    };

/// Normalises a greeting for the `"<greeting>, <name>"` composition.
///
/// The model is asked not to punctuate, but it sometimes returns "Good
/// afternoon!" anyway — which would render as "Good afternoon!, Oleg". Strip
/// any trailing mark and let the comma do the work. Falls back to the
/// deterministic greeting if the model returned nothing usable.
String greetingLead(String greeting, DateTime now) {
  final trimmed = greeting.trim().replaceAll(RegExp(r'[\s!?.,;:…]+$'), '');
  return trimmed.isEmpty ? greetingFor(now) : trimmed;
}

/// Number of days we still describe in days before switching to weeks.
const _daysPerWeek = 7;

/// Longest a record's name may run inside a sentence before it stops reading
/// like one. Titles are user-authored and can be a paragraph long.
const _maxLabelChars = 28;

/// Shortens a record's name for inline display, on a word boundary where it can.
String shortLabel(String title) {
  final trimmed = title.trim();
  if (trimmed.length <= _maxLabelChars) return trimmed;

  final clipped = trimmed.substring(0, _maxLabelChars);
  final lastSpace = clipped.lastIndexOf(' ');
  // Only break on a word if that leaves a reasonable amount of the name.
  final cut = lastSpace > _maxLabelChars ~/ 2 ? lastSpace : _maxLabelChars;

  return '${trimmed.substring(0, cut).trimRight()}…';
}

/// Human timing, always relative — "in 3h", "tomorrow", "in 2w", "1w overdue".
///
/// The model is given these strings rather than raw timestamps: LLM date
/// arithmetic is unreliable, and relative phrasing is what we want back anyway.
/// The scale runs minutes → hours → days → **weeks**, matching how the product
/// reasons about time.
String relativeLabel(SnapshotItem item, DateTime now) {
  final dueAt = item.dueAt;
  if (dueAt == null) return '';

  final delta = dueAt.difference(now);
  if (delta.isNegative) {
    final overdueBy = now.difference(dueAt);
    if (overdueBy.inDays >= _daysPerWeek) {
      return '${overdueBy.inDays ~/ _daysPerWeek}w overdue';
    }
    if (overdueBy.inDays >= 1) return '${overdueBy.inDays}d overdue';
    if (overdueBy.inHours >= 1) return '${overdueBy.inHours}h overdue';
    return 'just overdue';
  }

  if (delta.inMinutes < 60) return 'in ${delta.inMinutes}m';
  if (delta.inHours < 24) return 'in ${delta.inHours}h';
  if (delta.inDays == 1) return 'tomorrow';
  if (delta.inDays < _daysPerWeek) return 'in ${delta.inDays}d';
  return 'in ${delta.inDays ~/ _daysPerWeek}w';
}
