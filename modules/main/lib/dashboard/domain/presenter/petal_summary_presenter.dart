import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/models/dashboard_petal.dart';
import 'package:main/dashboard/domain/models/dashboard_petal_summary.dart';
import 'package:main/dashboard/domain/models/petal_stat.dart';
import 'package:main/dashboard/domain/petal_value_formatter.dart';

/// Every string the summary card can show, and the rules for picking them.
///
/// One file rather than five so that "what does slot 2 say, and why" is a
/// single place to look — and so the labels can be lifted into localization
/// later by changing this file alone. They are plain strings today because
/// that is what the screen already used; none of them live in `app_en.arb`.
abstract final class PetalSummaryPresenter {
  // Slot labels.
  static const String status = 'Status';

  /// Renamed from `Priority`, which described neither the value nor its source.
  static const String due = 'Due';
  static const String timing = 'Timing';
  static const String steps = 'Steps';
  static const String calories = 'Calories';
  static const String sleep = 'Sleep';
  static const String distance = 'Distance';
  static const String meetups = 'Meetups';
  static const String period = 'Period';
  static const String goals = 'Goals';
  static const String progress = 'Progress';
  static const String left = 'Left';
  static const String productiveTime = 'Productive Time';
  static const String leisureTime = 'Leisure Time';
  static const String difference = 'Difference';

  /// The chrome that doesn't depend on any fetched value — used to lay out a
  /// petal while it is still loading, so rotation lands on a card rather than
  /// a hole.
  static DashboardPetalSummary loadingFor(DashboardPetal petal) =>
      switch (petal) {
        DashboardPetal.work => DashboardPetalSummary.loading(
            petal: petal,
            title: _taskTitle(0),
            labels: const [status, due, timing],
            overview: _overview(petal),
          ),
        DashboardPetal.health => DashboardPetalSummary.loading(
            petal: petal,
            title: healthTitle,
            labels: const [steps, calories, sleep],
            overview: _overview(petal),
          ),
        DashboardPetal.relax => DashboardPetalSummary.loading(
            petal: petal,
            title: _relaxTitle(0),
            labels: const [productiveTime, leisureTime, difference],
            overview: _overview(petal),
          ),
        DashboardPetal.family => DashboardPetalSummary.loading(
            petal: petal,
            title: _meetupTitle(0),
            labels: const [meetups, timing, period],
            overview: _overview(petal),
          ),
        DashboardPetal.finance => DashboardPetalSummary.loading(
            petal: petal,
            title: _financeTitle(0),
            labels: const [goals, progress, left],
            overview: _overview(petal),
          ),
      };

  /// A petal whose fetch failed. Keeps the chrome, blanks the values, and says
  /// so in [PetalSummaryStatus] — "we could not look" is not "nothing to show".
  static DashboardPetalSummary errorFor(DashboardPetal petal) =>
      loadingFor(petal).copyWith(status: PetalSummaryStatus.error);

  // ---------------------------------------------------------------- Work ---

  static DashboardPetalSummary work(WorkSummary summary, DateTime now) {
    final dueAt = summary.nearestDue;

    final PetalStat dueStat;
    if (dueAt == null) {
      dueStat = const PetalStat.empty(due);
    } else if (summary.nearestDueIsOverdue) {
      dueStat = PetalValueFormatter.overdueStat(
        due,
        dueAt,
        isAllDay: summary.nearestDueIsAllDay,
      );
    } else {
      dueStat = PetalStat(
        label: due,
        value: PetalValueFormatter.due(
          dueAt,
          now: now,
          isAllDay: summary.nearestDueIsAllDay,
        ),
      );
    }

    final range = summary.timingToday;

    return DashboardPetalSummary(
      petal: DashboardPetal.work,
      title: _taskTitle(summary.totalToday),
      stats: [
        PetalStat(
          label: status,
          value: '${summary.completedToday}/${summary.totalToday} Today',
        ),
        dueStat,
        range == null
            ? const PetalStat.empty(timing)
            : PetalStat(
                label: timing,
                value: PetalValueFormatter.timingRange(range),
              ),
      ],
      overview: _overview(
        DashboardPetal.work,
        percent: summary.weeklyPercent,
      ),
      status: summary.hasAnything
          ? PetalSummaryStatus.data
          : PetalSummaryStatus.empty,
    );
  }

  // -------------------------------------------------------------- Health ---

  static const String healthTitle = 'Your Activity';

  static DashboardPetalSummary health(HealthSummary summary) {
    final denied = summary.missingPermission;

    PetalStat metric(String label, String? value) {
      if (value != null) return PetalStat(label: label, value: value);
      return denied == null
          ? PetalStat.empty(label)
          : DeniedPetalStat(label: label, permissionName: denied);
    }

    final stepCount = summary.steps;
    final kcal = summary.activeKcal;

    // Slot 3 is dynamic: sleep wins when it exists, distance is the fallback,
    // and the label follows whichever value won.
    final PetalStat thirdStat;
    switch (summary.thirdMetric) {
      case HealthThirdMetric.sleep:
        final value = summary.sleep;
        thirdStat = metric(
          sleep,
          value == null || value == Duration.zero
              ? null
              : PetalValueFormatter.duration(value),
        );
      case HealthThirdMetric.distance:
        thirdStat = metric(
          distance,
          PetalValueFormatter.km(summary.distanceKm!),
        );
    }

    return DashboardPetalSummary(
      petal: DashboardPetal.health,
      title: healthTitle,
      stats: [
        metric(
          steps,
          stepCount == null || stepCount <= 0
              ? null
              : PetalValueFormatter.count(stepCount),
        ),
        metric(
          calories,
          kcal == null || kcal <= 0
              ? null
              : '${PetalValueFormatter.count(kcal)} kcal',
        ),
        thirdStat,
      ],
      overview: _overview(
        DashboardPetal.health,
        percent: summary.weeklyPercent,
      ),
      status: denied != null
          ? PetalSummaryStatus.permissionDenied
          : summary.hasAnything
              ? PetalSummaryStatus.data
              : PetalSummaryStatus.empty,
    );
  }

  // -------------------------------------------------------------- Meetup ---

  static DashboardPetalSummary meetup(MeetupSummary summary) {
    final range = summary.timingToday;

    return DashboardPetalSummary(
      petal: DashboardPetal.family,
      title: _meetupTitle(summary.countToday),
      stats: [
        // Scoped to today, like the other two slots. A count of next month's
        // meet-ups under a header that reads "Today" is wrong in a way the
        // user has no way to detect.
        PetalStat(label: meetups, value: '${summary.countToday} Today'),
        range == null
            ? const PetalStat.empty(timing)
            : PetalStat(
                label: timing,
                value: PetalValueFormatter.timingRange(range),
              ),
        const PetalStat(label: period, value: 'Today'),
      ],
      overview: _overview(
        DashboardPetal.family,
        percent: summary.weeklyPercent,
      ),
      status: summary.hasAnything
          ? PetalSummaryStatus.data
          : PetalSummaryStatus.empty,
    );
  }

  // ------------------------------------------------------------- Finance ---

  static DashboardPetalSummary finance(FinanceSummary summary) {
    return DashboardPetalSummary(
      petal: DashboardPetal.finance,
      title: _financeTitle(summary.goalCount),
      stats: [
        PetalStat(label: goals, value: '${summary.goalCount} Active'),
        PetalStat(label: progress, value: '${summary.percent.round()}%'),
        summary.left > 0
            ? PetalStat(label: left, value: summary.left.round().toString())
            : const PetalStat.empty(left),
      ],
      overview: _overview(
        DashboardPetal.finance,
        percent: summary.percent,
      ),
      status: summary.hasAnything
          ? PetalSummaryStatus.data
          : PetalSummaryStatus.empty,
    );
  }

  // ---------------------------------------------------------- Relaxation ---

  static DashboardPetalSummary relaxation(RelaxationSummary summary) {
    // With nothing logged, "0h / 0h / 0h" asserts a balance that was never
    // measured. Em dashes say the true thing: no data.
    final stats = summary.hasAnything
        ? [
            PetalStat(
              label: productiveTime,
              value: PetalValueFormatter.duration(summary.productive),
            ),
            PetalStat(
              label: leisureTime,
              value: PetalValueFormatter.duration(summary.leisure),
            ),
            PetalStat(
              label: difference,
              value: PetalValueFormatter.signedHours(summary.difference),
            ),
          ]
        : const [
            PetalStat.empty(productiveTime),
            PetalStat.empty(leisureTime),
            PetalStat.empty(difference),
          ];

    return DashboardPetalSummary(
      petal: DashboardPetal.relax,
      title: _relaxTitle(summary.leftMinutes),
      stats: stats,
      overview: _overview(
        DashboardPetal.relax,
        percent: summary.weeklyPercent,
      ),
      status: summary.hasAnything
          ? PetalSummaryStatus.data
          : PetalSummaryStatus.empty,
    );
  }

  // --------------------------------------------------------------- Chrome ---

  static String _taskTitle(int total) =>
      'You Have $total ${total == 1 ? 'Task' : 'Tasks'}';

  static String _meetupTitle(int total) =>
      'You Have $total ${total == 1 ? 'Meetup' : 'Meetups'}';

  static String _financeTitle(int total) =>
      'You Have $total ${total == 1 ? 'Goal' : 'Goals'}';

  static String _relaxTitle(int minutesLeft) => 'You Have $minutesLeft Min Left';

  static PetalOverview _overview(DashboardPetal petal, {double? percent}) =>
      switch (petal) {
        DashboardPetal.work => PetalOverview(
            title: 'Ticket Overview',
            subtitle: 'Your weekly work progress.',
            percent: percent,
          ),
        DashboardPetal.health => PetalOverview(
            title: 'Health Overview',
            subtitle: 'Your weekly health progress.',
            percent: percent,
          ),
        DashboardPetal.relax => PetalOverview(
            title: 'Relax Overview',
            subtitle: 'Your weekly relax progress.',
            percent: percent,
          ),
        DashboardPetal.family => PetalOverview(
            title: 'Family Overview',
            subtitle: 'Your weekly family progress.',
            percent: percent,
          ),
        DashboardPetal.finance => PetalOverview(
            title: 'Finance Overview',
            subtitle: 'Your weekly finance progress.',
            percent: percent,
          ),
      };
}
