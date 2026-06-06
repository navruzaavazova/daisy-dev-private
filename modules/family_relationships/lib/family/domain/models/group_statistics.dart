/// Group-level aggregates for the Category Detail header, from
/// `GET /relationships/groups/{id}/statistics/`.
class GroupStatistics {
  const GroupStatistics({
    required this.memberCount,
    required this.interactionScore,
    required this.weeklyTargetInteractions,
    required this.actualWeeklyInteractions,
    required this.lastContactedAt,
  });

  final int memberCount;

  /// Backend-computed interaction score (treated as a 0–100 percentage).
  final num interactionScore;

  final int weeklyTargetInteractions;
  final int actualWeeklyInteractions;

  /// Most recent contact across the whole group (null if never contacted).
  final DateTime? lastContactedAt;
}
