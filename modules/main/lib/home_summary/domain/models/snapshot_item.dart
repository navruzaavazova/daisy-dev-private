/// Which feature area an item came from.
///
/// This is the *summary* taxonomy, deliberately distinct from `CategoryId`
/// (social/finance/tasks/relax), which is the AI intent-classifier taxonomy and
/// does not map 1:1 onto the feature modules.
///
/// [isSummarised] is the single switch controlling which categories reach the
/// user. Classification is always accurate — `categoryFrom` still labels a
/// leisure event as leisure — but only summarised categories are surfaced. That
/// separation means turning a category on is a one-word change here, with no
/// adapter, projector, prompt, or widget edits.
enum SnapCategory {
  work(isSummarised: true),
  family(isSummarised: true),
  health(isSummarised: true),

  /// Off: the finance module is UI-only, and the backend exposes no finance
  /// discriminator on `/events/` — code `1` comes back as `category_display:
  /// "Work"` and is also the placeholder the finance *and* leisure "add event"
  /// buttons write. Flip to `true` once a real finance category id exists.
  finance(isSummarised: false),

  /// Off: still in development. The data path works (code `4` classifies
  /// correctly), so flipping this to `true` is all that's needed.
  leisure(isSummarised: false);

  const SnapCategory({required this.isSummarised});

  /// Whether items in this category are shown to the user today.
  final bool isSummarised;

  /// The categories currently surfaced. Handy for tests and diagnostics.
  static Iterable<SnapCategory> get summarised =>
      values.where((category) => category.isSummarised);
}

/// The shape of an item. Event-shaped modules (tasks, events, meet-ups) and
/// metric-shaped modules (health steps/calories) collapse into one type so the
/// summary pipeline never branches per category.
enum SnapItemKind { event, task, contact, metric }

/// Deterministic urgency.
///
/// Always computed in Dart from real [DateTime]s — never inferred by an LLM,
/// whose date arithmetic is unreliable. The model is *told* the urgency and
/// asked to phrase it; ordering is re-applied locally after parsing.
enum SnapUrgency {
  overdue,
  soon,
  upcoming,
  none;

  /// Sort weight — lower sorts first.
  int get rank => switch (this) {
        SnapUrgency.overdue => 0,
        SnapUrgency.soon => 1,
        SnapUrgency.upcoming => 2,
        SnapUrgency.none => 3,
      };

  bool get isUrgent => this == overdue || this == soon;
}

/// Where tapping an item takes the user.
enum NavTargetKind { eventDetail, personDetail, healthDashboard, workList, none }

/// Anything past this horizon is not "upcoming" for summary purposes.
///
/// Kept in step with [SnapshotWindow.around]'s forward edge, so everything the
/// projection actually fetches is rankable rather than silently sorting last.
const _upcomingHorizon = Duration(days: 14);

/// Anything due within this window is "soon".
const _soonHorizon = Duration(hours: 6);

/// Computes urgency from an item's timing. Completed work is never urgent.
///
/// The deadline is [end] when present, otherwise [start] — a task with only a
/// start time is treated as due then.
SnapUrgency computeUrgency({
  required DateTime now,
  DateTime? start,
  DateTime? end,
  bool completed = false,
}) {
  if (completed) return SnapUrgency.none;

  final dueAt = end ?? start;
  if (dueAt == null) return SnapUrgency.none;

  if (dueAt.isBefore(now)) return SnapUrgency.overdue;

  final untilDue = dueAt.difference(now);
  if (untilDue <= _soonHorizon) return SnapUrgency.soon;
  if (untilDue <= _upcomingHorizon) return SnapUrgency.upcoming;
  return SnapUrgency.none;
}

/// A uniform, category-agnostic projection of one thing the user cares about.
class SnapshotItem {
  const SnapshotItem({
    required this.category,
    required this.kind,
    required this.title,
    required this.nav,
    required this.urgency,
    this.recordId,
    this.subtitle,
    this.start,
    this.end,
    this.status,
    this.value,
    this.unit,
    this.target,
  });

  final SnapCategory category;
  final SnapItemKind kind;
  final String title;
  final NavTargetKind nav;
  final SnapUrgency urgency;

  /// Backend id, used for deep-linking. Null for metrics, which have no record.
  final int? recordId;

  /// Secondary line. Also carries the display name for `personDetail`, whose
  /// generated route requires a `title` alongside `personId`.
  final String? subtitle;

  final DateTime? start;
  final DateTime? end;
  final String? status;

  /// Metrics only (e.g. 8500 / 'steps').
  final num? value;
  final String? unit;

  /// The user's own goal for [value], when one exists — only Apple's Move,
  /// Exercise and Stand rings carry one. Steps never do: Apple Health has no
  /// step goal, so a step count stays a bare fact rather than progress.
  ///
  /// A shortfall is never urgent. Metrics keep [SnapUrgency.none] so an unmet
  /// goal can never outrank a real overdue task; Daisy nudges, she doesn't nag.
  final num? target;

  /// Whether this metric can be phrased as progress rather than a bare number.
  bool get hasGoal => target != null && value != null;

  /// Whether the user has already reached their goal.
  bool get isGoalMet => hasGoal && value! >= target!;

  /// The moment this item comes due: deadline first, then start.
  DateTime? get dueAt => end ?? start;

  /// Whether tapping this item can actually open something.
  bool get isNavigable =>
      nav == NavTargetKind.healthDashboard ||
      nav == NavTargetKind.workList ||
      (nav != NavTargetKind.none && recordId != null);

  Map<String, dynamic> toJson() => {
        'category': category.name,
        'kind': kind.name,
        'title': title,
        'nav': nav.name,
        'urgency': urgency.name,
        'recordId': recordId,
        'subtitle': subtitle,
        'start': start?.toIso8601String(),
        'end': end?.toIso8601String(),
        'status': status,
        'value': value,
        'unit': unit,
        'target': target,
      };

  factory SnapshotItem.fromJson(Map<String, dynamic> json) => SnapshotItem(
        category: _enumByName(
          SnapCategory.values,
          json['category'] as String?,
          SnapCategory.work,
        ),
        kind: _enumByName(
          SnapItemKind.values,
          json['kind'] as String?,
          SnapItemKind.event,
        ),
        title: (json['title'] as String?) ?? '',
        nav: _enumByName(
          NavTargetKind.values,
          json['nav'] as String?,
          NavTargetKind.none,
        ),
        urgency: _enumByName(
          SnapUrgency.values,
          json['urgency'] as String?,
          SnapUrgency.none,
        ),
        recordId: json['recordId'] as int?,
        subtitle: json['subtitle'] as String?,
        start: _parseDate(json['start']),
        end: _parseDate(json['end']),
        status: json['status'] as String?,
        value: json['value'] as num?,
        unit: json['unit'] as String?,
        target: json['target'] as num?,
      );
}

/// Resolves an enum by `name`, falling back when the persisted blob predates a
/// rename. Keeps a stale cache from crashing the home screen.
T _enumByName<T extends Enum>(List<T> values, String? name, T fallback) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  return fallback;
}

DateTime? _parseDate(Object? raw) =>
    raw is String ? DateTime.tryParse(raw) : null;
