/// A single financial goal as returned by `GET /api/v1/finance/goals/`.
///
/// Amounts and progress come off the wire as strings (e.g. "2000.00", "-113")
/// so they're parsed leniently into numbers here; a malformed value falls back
/// to 0 rather than throwing, so one bad row can't break the whole dashboard.
class GoalModel {
  const GoalModel({
    required this.id,
    required this.title,
    required this.goalType,
    required this.targetAmount,
    required this.currentAmount,
    required this.isActive,
    this.userId,
    this.targetDate,
    this.progressPercentage,
  });

  final int id;
  final int? userId;
  final String title;
  final String goalType;
  final double targetAmount;
  final double currentAmount;
  final DateTime? targetDate;
  final bool isActive;

  /// Server-reported completion percentage. Null when absent — callers fall
  /// back to [fraction] derived from the amounts.
  final double? progressPercentage;

  /// 0..1 completion used by the progress bar. Prefers the server percentage;
  /// otherwise derives it from current/target. Clamped so a rogue negative or
  /// over-100 value can't paint outside the track.
  double get fraction {
    final pct = progressPercentage;
    final raw = pct != null ? pct / 100 : (targetAmount <= 0 ? 0 : currentAmount / targetAmount);
    return raw.clamp(0, 1).toDouble();
  }

  /// A goal is done when it's been saved in full (or the backend flipped it
  /// inactive). Drives the "Completed" pill on the card.
  bool get isCompleted => !isActive || (targetAmount > 0 && currentAmount >= targetAmount);

  /// Unwraps the single-goal envelope `{ success, message, data: {...} }`
  /// returned by the detail / create / update / progress endpoints.
  factory GoalModel.fromResponseJson(Map<String, dynamic> json) =>
      GoalModel.fromJson(json['data'] as Map<String, dynamic>? ?? const {});

  factory GoalModel.fromJson(Map<String, dynamic> json) => GoalModel(
        id: (json['id'] as num?)?.toInt() ?? 0,
        userId: (json['user_id'] as num?)?.toInt(),
        title: json['title'] as String? ?? '',
        goalType: json['goal_type'] as String? ?? 'saving',
        targetAmount: _toDouble(json['target_amount']),
        currentAmount: _toDouble(json['current_amount']),
        targetDate: _toDate(json['target_date']),
        isActive: json['is_active'] as bool? ?? true,
        progressPercentage: _toDoubleOrNull(json['progress_percentage']),
      );

  static double _toDouble(Object? v) => _toDoubleOrNull(v) ?? 0;

  static double? _toDoubleOrNull(Object? v) {
    if (v == null) return null;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString());
  }

  static DateTime? _toDate(Object? v) {
    if (v is! String || v.isEmpty) return null;
    return DateTime.tryParse(v);
  }
}

/// One page of goals plus the aggregate totals the dashboard ring needs.
class GoalsPage {
  const GoalsPage({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<GoalModel> results;

  /// Total money saved across the returned goals (the ring's big number).
  double get totalSaved =>
      results.fold(0, (sum, g) => sum + g.currentAmount);

  double get totalTarget =>
      results.fold(0, (sum, g) => sum + g.targetAmount);

  /// 0..1 overall progress = saved / target across all goals.
  double get overallFraction =>
      totalTarget <= 0 ? 0 : (totalSaved / totalTarget).clamp(0, 1).toDouble();

  factory GoalsPage.fromResponseJson(Map<String, dynamic> json) {
    // Envelope: { success, message, data: { count, next, previous, results } }
    final data = json['data'] as Map<String, dynamic>? ?? const {};
    final rawResults = data['results'] as List? ?? const [];
    return GoalsPage(
      count: (data['count'] as num?)?.toInt() ?? rawResults.length,
      next: data['next'] as String?,
      previous: data['previous'] as String?,
      results: rawResults
          .whereType<Map<String, dynamic>>()
          .map(GoalModel.fromJson)
          .toList(),
    );
  }
}
