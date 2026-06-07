/// Family dashboard payload (`GET /relationships/dashboard/`): the weekly
/// activity series plus per-relationship interaction scores for the same range.
class DashboardData {
  const DashboardData({
    required this.activity,
    required this.relationships,
  });

  final List<ActivityDay> activity;
  final List<DashboardRelationship> relationships;
}

/// One day in the weekly activity chart.
class ActivityDay {
  const ActivityDay({
    required this.date,
    required this.dateCompact,
    required this.weekday,
    required this.weekdayCompact,
    required this.target,
    required this.actual,
    required this.interactionScore,
    required this.interactionScoreCompact,
  });

  final DateTime? date;

  /// Day-of-month number shown under the bar (e.g. 21).
  final int dateCompact;
  final String weekday;
  final String weekdayCompact;

  /// Goal interactions for the day (the light bar).
  final double target;

  /// Achieved interactions for the day (the saturated bar).
  final double actual;
  final double interactionScore;
  final double interactionScoreCompact;
}

/// A relationship group with its interaction score for the selected week.
///
/// Icon and colour from the API are intentionally ignored — the grid styles
/// each card from the design system (see the screen's `_styleFor`).
class DashboardRelationship {
  const DashboardRelationship({
    required this.id,
    required this.name,
    required this.interactionScore,
  });

  final int id;
  final String name;
  final double interactionScore;
}
