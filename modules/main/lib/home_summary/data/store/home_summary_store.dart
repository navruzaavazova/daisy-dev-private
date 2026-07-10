import 'dart:convert';

import 'package:common_base/common_base.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';

/// Persists the latest [SummarySnapshot] so home can paint real content on the
/// very first frame — before any network call resolves.
///
/// Whole-object replace, never append: the backend owns the truth, so a stale
/// snapshot is simply superseded. Follows the existing `TaskCalendarStore`
/// pattern (sync read, async write, corruption-safe decode).
class HomeSummaryStore {
  const HomeSummaryStore({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  /// Returns null when absent, empty, or unreadable. A snapshot written by an
  /// older build must never crash the home screen — it is just a cache.
  SummarySnapshot? read() {
    final raw = _localStorage.getString(LocalStorageKey.homeSummarySnapshot);
    if (raw == null || raw.isEmpty) return null;

    try {
      return SummarySnapshot.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> write(SummarySnapshot snapshot) => _localStorage.setString(
        LocalStorageKey.homeSummarySnapshot,
        jsonEncode(snapshot.toJson()),
      );

  Future<void> clear() =>
      _localStorage.remove(LocalStorageKey.homeSummarySnapshot);

  /// The last AI-generated copy. Returns null when absent, unreadable, or
  /// written by a build whose segment rules differed — the widget then falls
  /// back to deterministic copy and the bloc regenerates once.
  HomeSummaryResult? readResult() {
    final raw = _localStorage.getString(LocalStorageKey.homeSummaryResult);
    if (raw == null || raw.isEmpty) return null;

    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      // A cached result is replayed verbatim, never re-derived. Replaying one
      // written under older rules would resurrect bugs we have already fixed.
      if (!HomeSummaryResult.isCurrentSchema(json)) return null;

      return HomeSummaryResult.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Future<void> writeResult(HomeSummaryResult result) =>
      _localStorage.setString(
        LocalStorageKey.homeSummaryResult,
        jsonEncode(result.toJson()),
      );

  /// Whether this account signed up on this device and has not yet had anything
  /// to summarise.
  ///
  /// Defaults to false when absent, and that default is the safety property:
  /// an established user upgrading to this build has no flag, and must never be
  /// welcomed as though they were new.
  bool isFirstRunPending() =>
      _localStorage.getBool(LocalStorageKey.homeSummaryFirstRunPending) ?? false;

  Future<void> setFirstRunPending(bool value) =>
      _localStorage.setBool(LocalStorageKey.homeSummaryFirstRunPending, value);
}
