import 'package:main/dashboard/domain/task_day_scope.dart';

/// Typed results of each category's fetch, before any formatting.
///
/// These stay in domain terms — counts, instants, durations — so the derived
/// logic can be tested without a widget tree and without asserting on strings.
/// Turning them into the shared [DashboardPetalSummary] is a separate,
/// separately testable step.

class WorkSummary {
  const WorkSummary({
    required this.completedToday,
    required this.totalToday,
    required this.completedThisWeek,
    required this.totalThisWeek,
    this.nearestDue,
    this.nearestDueIsOverdue = false,
    this.nearestDueIsAllDay = false,
    this.timingToday,
  });

  const WorkSummary.empty()
      : completedToday = 0,
        totalToday = 0,
        completedThisWeek = 0,
        totalThisWeek = 0,
        nearestDue = null,
        nearestDueIsOverdue = false,
        nearestDueIsAllDay = false,
        timingToday = null;

  final int completedToday;
  final int totalToday;

  final int completedThisWeek;
  final int totalThisWeek;

  /// Soonest deadline among incomplete tasks, unrestricted by day.
  final DateTime? nearestDue;

  /// True when that deadline is already missed — see [TaskDayScope.isOverdue].
  final bool nearestDueIsOverdue;

  /// True when that deadline belongs to a whole-day task, which must render as
  /// a date rather than as 23:59.
  final bool nearestDueIsAllDay;

  final TimingRange? timingToday;

  /// The weekly ring. Null rather than 0 when the week is empty: a bare track
  /// says "nothing scheduled", a 0% ring says "you have failed at everything".
  double? get weeklyPercent =>
      totalThisWeek == 0 ? null : (completedThisWeek / totalThisWeek) * 100;

  bool get hasAnything => totalToday > 0 || totalThisWeek > 0 || nearestDue != null;
}

/// Which metric won the third Health slot.
///
/// Decided at runtime per user, not at compile time — the label follows the
/// value, so this drives both.
enum HealthThirdMetric { sleep, distance }

class HealthSummary {
  const HealthSummary({
    this.steps,
    this.activeKcal,
    this.sleep,
    this.distanceMeters,
    this.activeDaysThisWeek,
    this.stepGoal,
    this.missingPermission,
  });

  const HealthSummary.denied(String permission)
      : steps = null,
        activeKcal = null,
        sleep = null,
        distanceMeters = null,
        activeDaysThisWeek = null,
        stepGoal = null,
        missingPermission = permission;

  final double? steps;
  final double? activeKcal;
  final Duration? sleep;
  final double? distanceMeters;

  /// Days out of the last seven that met [stepGoal]. Null when the per-day
  /// history could not be read.
  final int? activeDaysThisWeek;
  final int? stepGoal;

  /// Names the grant that is missing, so the UI can prompt for the right one.
  /// Coarse today — see [HealthSummaryRepository].
  final String? missingPermission;

  /// **Sleep takes priority.** Distance is the fallback, used only when sleep
  /// cannot realistically be obtained — not granted, not recorded, or zero.
  ///
  /// When neither is available the slot still reports [HealthThirdMetric.sleep]
  /// so it renders the priority metric's label above an em dash, rather than
  /// silently relabelling itself to a metric we also don't have.
  HealthThirdMetric get thirdMetric {
    final hasSleep = sleep != null && sleep! > Duration.zero;
    if (hasSleep) return HealthThirdMetric.sleep;
    final hasDistance = distanceMeters != null && distanceMeters! > 0;
    return hasDistance ? HealthThirdMetric.distance : HealthThirdMetric.sleep;
  }

  double? get distanceKm =>
      distanceMeters == null ? null : distanceMeters! / 1000;

  /// Percentage of the last seven days that met the step goal.
  double? get weeklyPercent =>
      activeDaysThisWeek == null ? null : (activeDaysThisWeek! / 7) * 100;

  bool get hasAnything =>
      (steps ?? 0) > 0 || (activeKcal ?? 0) > 0 || sleep != null || (distanceMeters ?? 0) > 0;
}

class MeetupSummary {
  const MeetupSummary({
    required this.countToday,
    this.timingToday,
    this.weeklyPercent,
  });

  const MeetupSummary.empty()
      : countToday = 0,
        timingToday = null,
        weeklyPercent = null;

  final int countToday;
  final TimingRange? timingToday;
  final double? weeklyPercent;

  bool get hasAnything => countToday > 0;
}

class FinanceSummary {
  const FinanceSummary({
    required this.goalCount,
    required this.percent,
    required this.left,
  });

  const FinanceSummary.empty()
      : goalCount = 0,
        percent = 0,
        left = 0;

  final int goalCount;
  final double percent;
  final double left;

  bool get hasAnything => goalCount > 0;
}

class RelaxationSummary {
  const RelaxationSummary({
    required this.productive,
    required this.leisure,
    required this.sessionCountToday,
    this.goalMinutes = 0,
    this.leftMinutes = 0,
    this.weeklyPercent,
  });

  const RelaxationSummary.empty()
      : productive = Duration.zero,
        leisure = Duration.zero,
        sessionCountToday = 0,
        goalMinutes = 0,
        leftMinutes = 0,
        weeklyPercent = null;

  /// Active relaxation. See [RelaxationSummaryRepository] for the mapping.
  final Duration productive;

  /// Passive + hobby.
  final Duration leisure;

  final int sessionCountToday;

  final int goalMinutes;
  final int leftMinutes;
  final double? weeklyPercent;

  /// Signed, and derived here rather than in the widget.
  Duration get difference => productive - leisure;

  /// Whether the three slots have anything truthful to say.
  ///
  /// With no sessions logged, `0h / 0h` asserts "you did equal amounts of
  /// nothing" when the truth is "we have no data" — so the slots go to em
  /// dashes instead. The labels are accurate the moment real sessions exist;
  /// they only lie at zero.
  bool get hasAnything => sessionCountToday > 0;
}
