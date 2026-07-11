import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:main/home_summary/domain/category_mapping.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// Resolves a record's category from the backend's own taxonomy.
///
/// `GET /api/v1/categories/` returns `{id, name, slug}` — the authoritative
/// id↔name table. Without it the client can only guess, and the guess is bad:
/// code `1` comes back as `category_display: "Work"` yet is *also* the
/// placeholder written by the finance and leisure "add event" buttons, and by
/// the Apple-calendar importer. Guessing there would mislabel records and
/// deep-link them to the wrong screen.
///
/// So we ask. The table is fetched once, cached for the process, and consulted
/// before any heuristic. `WorkWeekStatsCubit` already resolves `slug == 'work'`
/// this way; this generalises it to every category.
///
/// Best-effort by design: if the fetch fails we fall back to [categoryFrom] and
/// retry on the next projection. A category lookup must never break the summary.
class CategoryResolver {
  CategoryResolver({required GetCategoriesUseCase getCategories})
      : _getCategories = getCategories;

  final GetCategoriesUseCase _getCategories;

  /// Backend category id → our taxonomy. Null until a successful fetch.
  Map<int, SnapCategory>? _byId;

  /// De-duplicates concurrent loads: adapters run in parallel and all call
  /// [ensureLoaded], but only one request should go out.
  Future<void>? _inFlight;

  /// Whether the authoritative table is available.
  bool get isLoaded => _byId != null;

  /// Idempotent. Safe to await from every adapter on every projection.
  Future<void> ensureLoaded() {
    if (_byId != null) return Future<void>.value();
    return _inFlight ??= _load();
  }

  Future<void> _load() async {
    try {
      final result = await _getCategories(NoParams());

      result.fold(
        onFailure: (_) {},
        onSuccess: (categories) {
          final table = <int, SnapCategory>{};
          for (final category in categories) {
            // Slug is the stable machine key; the display name is the fallback.
            final resolved = categoryFromName(category.slug) ??
                categoryFromName(category.name);
            if (resolved != null) table[category.id] = resolved;
          }
          // An empty table means we understood nothing — keep guessing instead
          // of locking in a mapping that resolves every id to the fallback.
          if (table.isNotEmpty) _byId = table;
        },
      );
    } catch (_) {
      // Offline, 500, malformed payload — all mean "keep using the heuristic".
    } finally {
      // Cleared either way, so a failed load is retried on the next projection.
      _inFlight = null;
    }
  }

  /// Event category codes this app *writes*, which contradict `/categories/`.
  ///
  /// `GET /api/v1/categories/` reports `3 = Relax` and `4 = Finance`. Yet the
  /// only client code that ever writes those codes to `/events/` is:
  ///   - family:  `_familyCategory = 3` (meet_up_remote_data_source.dart:19),
  ///              and `'category': 3` in the AI meet-up submitter;
  ///   - leisure: `categoryId: 4` throughout leisure_relaxation.
  ///
  /// So in this app's data, a category-3 event *is* a family meet-up. Either
  /// `/events/` uses a different id namespace from `/categories/`, or meet-ups
  /// have been filed under Relax for a long time. Until that is settled with the
  /// backend, the app's own convention wins for these two codes — otherwise the
  /// table would reclassify every meet-up as leisure, and the category gate
  /// would drop them from the summary entirely.
  ///
  /// Neither Relax nor Finance is implemented, so no records legitimately carry
  /// these codes for their nominal meaning.
  static const _appEventConventions = {
    3: SnapCategory.family,
    4: SnapCategory.leisure,
  };

  /// Resolves in order of how much we trust the source.
  ///
  /// 1. `category_display` — the backend's own label **for this exact record**.
  ///    Namespace-proof: whatever the id means, this is what the server calls
  ///    this record.
  /// 2. [_appEventConventions] — codes this app itself writes, where the table
  ///    is known to disagree.
  /// 3. The `/categories/` id table — authoritative everywhere else, and the
  ///    only thing that gets ids 5/6/7 right (the heuristic calls them "work").
  /// 4. The documented heuristic, for records carrying none of the above.
  SnapCategory resolve({int? code, String? display}) {
    final byDisplay = categoryFromName(display);
    if (byDisplay != null) return byDisplay;

    if (code != null) {
      final byConvention = _appEventConventions[code];
      if (byConvention != null) return byConvention;

      final authoritative = _byId?[code];
      if (authoritative != null) return authoritative;
    }

    return categoryFrom(code: code, display: display);
  }
}
