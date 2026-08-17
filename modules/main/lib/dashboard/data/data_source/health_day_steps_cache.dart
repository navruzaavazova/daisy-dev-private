import 'dart:convert';

import 'package:common_base/common_base.dart';

/// Step totals for days that have already ended, keyed `yyyy-mm-dd`.
///
/// The health ring needs seven days of step counts, and the backend stats feed
/// aggregates over whatever window it is given with no per-day series — so it
/// costs one request per day. But **a finished day never changes**: once
/// yesterday is over, its step total is fixed forever.
///
/// So only the current day is ever re-fetched. On a first run the sweep still
/// costs seven requests; every run after that costs two — yesterday (newly
/// complete, so not yet cached) and today.
///
/// The invariant that makes this safe: a day is only written here when it is
/// fetched *after it has ended*. A partial read of the day in progress must
/// never be persisted, or the ring would remember a step count taken at 3pm as
/// though it were the whole day.
class HealthDayStepsCache {
  const HealthDayStepsCache({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  /// Two weeks is comfortably more than the seven days the ring asks for, and
  /// keeps the entry small enough to live beside the other local state.
  static const int _retainDays = 14;

  Map<String, double> read() {
    final raw = _localStorage.getString(LocalStorageKey.healthDailyStepsCache);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      return {
        for (final entry in decoded.entries)
          if (entry.key is String && entry.value is num)
            entry.key as String: (entry.value as num).toDouble(),
      };
    } catch (_) {
      // A corrupt entry costs one extra sweep, not a broken card.
      return {};
    }
  }

  /// Merges [days] over what is already stored and prunes anything older than
  /// [_retainDays] relative to [now].
  Future<void> write(Map<String, double> days, DateTime now) {
    final merged = {...read(), ...days};
    final cutoff = DateTime(now.year, now.month, now.day)
        .subtract(const Duration(days: _retainDays));

    merged.removeWhere((key, _) {
      final date = DateTime.tryParse(key);
      return date == null || date.isBefore(cutoff);
    });

    return _localStorage.setString(
      LocalStorageKey.healthDailyStepsCache,
      jsonEncode(merged),
    );
  }

  static String keyFor(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';
}
