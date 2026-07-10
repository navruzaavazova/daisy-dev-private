import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// Maps a backend record onto a [SnapCategory].
///
/// **Prefer the display name.** The backend ships `category_display` on every
/// event/task (observed in production: `{"category": 1, "category_display":
/// "Work"}`), and the home screen already keys its stat cards off that string
/// rather than the integer. Names survive id changes; ids do not.
///
/// The integer is only a fallback, and a partial one. Evidence for each code:
///  - `3` = family — conclusive (meet-up queries, `_familyCategory`, the AI
///    meet-up submitter all hardcode it).
///  - `4` = leisure — strong (every leisure query and comment).
///  - `2` = health — moderate (only the fitness-import path uses it).
///  - `1` = **not trustworthy.** It reads as "Work" in production data, but it
///    is also passed as a copy-paste placeholder by the finance *and* leisure
///    "add event" buttons, and by the Apple-calendar importer. Never infer
///    finance from it.
///
/// Anything unrecognised falls back to [SnapCategory.work]: a wrong icon is
/// cheap, a wrong deep-link is not.
SnapCategory categoryFrom({int? code, String? display}) =>
    categoryFromName(display) ??
    switch (code) {
      2 => SnapCategory.health,
      3 => SnapCategory.family,
      4 => SnapCategory.leisure,
      _ => SnapCategory.work,
    };

/// Maps a category *name or slug* onto a [SnapCategory], or null when we don't
/// recognise it.
///
/// Returning null rather than defaulting is what lets `CategoryResolver` tell
/// "the backend calls this Finance" apart from "we have no idea, assume work".
/// Keywords mirror the substring matching the home stat cards already use.
SnapCategory? categoryFromName(String? nameOrSlug) {
  final name = nameOrSlug?.trim().toLowerCase();
  if (name == null || name.isEmpty) return null;

  if (_matches(name, const ['work', 'study'])) return SnapCategory.work;
  if (_matches(name, const ['health', 'sport'])) return SnapCategory.health;
  if (_matches(name, const ['family', 'social', 'relation'])) {
    return SnapCategory.family;
  }
  if (_matches(name, const ['finance', 'money'])) return SnapCategory.finance;
  if (_matches(name, const ['relax', 'leisure'])) return SnapCategory.leisure;

  return null;
}

bool _matches(String name, List<String> keywords) => keywords.any(name.contains);
