import 'package:flutter_test/flutter_test.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/models/dashboard_petal_summary.dart';
import 'package:main/dashboard/domain/models/petal_stat.dart';
import 'package:main/dashboard/domain/presenter/petal_summary_presenter.dart';
import 'package:main/dashboard/domain/task_day_scope.dart';

final _now = DateTime(2026, 8, 13, 15);

void main() {
  group('Health slot 3 — sleep vs distance', () {
    test('sleep wins when it is available', () {
      final summary = PetalSummaryPresenter.health(
        const HealthSummary(
          steps: 7412,
          activeKcal: 480,
          sleep: Duration(hours: 7, minutes: 20),
          distanceMeters: 5200,
        ),
      );

      expect(summary.stats[2].label, 'Sleep');
      expect(summary.stats[2].value, '7h 20m');
    });

    test('distance is the fallback when sleep was never recorded', () {
      final summary = PetalSummaryPresenter.health(
        const HealthSummary(steps: 7412, activeKcal: 480, distanceMeters: 5200),
      );

      // The label follows the value — this is the whole point of slot 3.
      expect(summary.stats[2].label, 'Distance');
      expect(summary.stats[2].value, '5.2 km');
    });

    test('zero sleep is treated as no sleep, not as a value of zero', () {
      final summary = PetalSummaryPresenter.health(
        const HealthSummary(sleep: Duration.zero, distanceMeters: 3000),
      );

      expect(summary.stats[2].label, 'Distance');
      expect(summary.stats[2].value, '3.0 km');
    });

    test('zero distance does not win the slot either', () {
      final summary = PetalSummaryPresenter.health(
        const HealthSummary(steps: 900, distanceMeters: 0),
      );

      // Neither metric is available: the slot keeps the priority metric's label
      // rather than relabelling itself to something we also don't have.
      expect(summary.stats[2].label, 'Sleep');
      expect(summary.stats[2].value, PetalStat.emptyValue);
    });

    test('with neither metric the slot shows the priority label and a dash',
        () {
      final summary = PetalSummaryPresenter.health(const HealthSummary());

      expect(summary.stats[2].label, 'Sleep');
      expect(summary.stats[2].value, PetalStat.emptyValue);
    });
  });

  group('Health card', () {
    test('the title is static — no activity count', () {
      final summary = PetalSummaryPresenter.health(const HealthSummary());
      expect(summary.title, 'Your Activity');
    });

    test('missing metrics render as em dashes', () {
      final summary = PetalSummaryPresenter.health(const HealthSummary());

      expect(summary.stats.map((s) => s.value),
          everyElement(PetalStat.emptyValue));
      expect(summary.status, PetalSummaryStatus.empty);
    });

    test('a denied permission is named on every withheld slot', () {
      final summary = PetalSummaryPresenter.health(
        const HealthSummary.denied('steps'),
      );

      expect(summary.status, PetalSummaryStatus.permissionDenied);
      expect(summary.stats.first.state, PetalStatState.permissionDenied);
      expect(summary.stats.first.permission, 'steps');
    });

    test('the ring is active days out of seven', () {
      const summary = HealthSummary(activeDaysThisWeek: 5, stepGoal: 7000);
      expect(summary.weeklyPercent, closeTo(71.4, 0.1));
    });

    test('no readable history leaves the ring undefined rather than zero', () {
      expect(const HealthSummary().weeklyPercent, isNull);
    });
  });

  group('Relaxation', () {
    test('the difference is signed and derived, not rendered by the widget',
        () {
      final summary = PetalSummaryPresenter.relaxation(
        const RelaxationSummary(
          productive: Duration(hours: 4),
          leisure: Duration(hours: 1, minutes: 30),
          sessionCountToday: 3,
        ),
      );

      expect(summary.stats[0].value, '4h');
      expect(summary.stats[1].value, '1h 30m');
      expect(summary.stats[2].value, '+2.5h');
    });

    test('more leisure than productive reads as negative', () {
      final summary = PetalSummaryPresenter.relaxation(
        const RelaxationSummary(
          productive: Duration(hours: 1),
          leisure: Duration(hours: 2),
          sessionCountToday: 2,
        ),
      );

      expect(summary.stats[2].value, '-1h');
    });

    test('with nothing logged all three slots are em dashes, not zeroes', () {
      // "0h / 0h / 0h" asserts you did equal amounts of nothing. The truth is
      // that we have no data, and the em dash already means exactly that.
      final summary = PetalSummaryPresenter.relaxation(
        const RelaxationSummary.empty(),
      );

      expect(summary.stats.map((s) => s.value),
          everyElement(PetalStat.emptyValue));
      expect(summary.stats.map((s) => s.label),
          ['Productive Time', 'Leisure Time', 'Difference']);
      expect(summary.status, PetalSummaryStatus.empty);
    });
  });

  group('Work', () {
    WorkSummary work({
      int completedToday = 1,
      int totalToday = 3,
      DateTime? due,
      bool overdue = false,
      bool allDay = false,
      TimingRange? timing,
    }) =>
        WorkSummary(
          completedToday: completedToday,
          totalToday: totalToday,
          completedThisWeek: 4,
          totalThisWeek: 10,
          nearestDue: due,
          nearestDueIsOverdue: overdue,
          nearestDueIsAllDay: allDay,
          timingToday: timing,
        );

    test('Status is completed over total, scoped to today', () {
      final summary = PetalSummaryPresenter.work(work(), _now);
      expect(summary.stats[0].label, 'Status');
      expect(summary.stats[0].value, '1/3 Today');
    });

    test('slot 2 is labelled Due, not Priority', () {
      final summary = PetalSummaryPresenter.work(work(), _now);
      expect(summary.stats[1].label, 'Due');
    });

    test('a deadline today shows the time', () {
      final summary = PetalSummaryPresenter.work(
        work(due: DateTime(2026, 8, 13, 17)),
        _now,
      );
      expect(summary.stats[1].value, '17:00');
    });

    test('a deadline further out shows a short date', () {
      final summary = PetalSummaryPresenter.work(
        work(due: DateTime(2026, 8, 27, 17)),
        _now,
      );
      expect(summary.stats[1].value, '27 Aug');
    });

    test('an all-day deadline shows a date, never 23:59', () {
      final summary = PetalSummaryPresenter.work(
        work(due: DateTime(2026, 8, 13, 23, 59, 59), allDay: true),
        _now,
      );
      expect(summary.stats[1].value, '13 Aug');
    });

    test('a missed deadline renders an overdue state', () {
      final summary = PetalSummaryPresenter.work(
        work(due: DateTime(2026, 8, 11, 10), overdue: true),
        _now,
      );

      expect(summary.stats[1].value, 'Overdue 11 Aug');
      expect(summary.stats[1].state, PetalStatState.overdue);
    });

    test('no incomplete deadline anywhere leaves the slot blank', () {
      final summary = PetalSummaryPresenter.work(work(), _now);
      expect(summary.stats[1].value, PetalStat.emptyValue);
    });

    test('Timing is the range of today\'s timed tasks', () {
      final summary = PetalSummaryPresenter.work(
        work(
          timing: TimingRange(
            start: DateTime(2026, 8, 13, 9),
            end: DateTime(2026, 8, 13, 18),
          ),
        ),
        _now,
      );

      expect(summary.stats[2].label, 'Timing');
      expect(summary.stats[2].value, '09:00 – 18:00');
    });

    test('Timing is blank when no task today carries times', () {
      final summary = PetalSummaryPresenter.work(work(), _now);
      expect(summary.stats[2].value, PetalStat.emptyValue);
    });

    test('the ring uses the weekly union, so it cannot disagree with Slot 1',
        () {
      final summary = PetalSummaryPresenter.work(work(), _now);
      expect(summary.overview.percent, 40);
      expect(summary.overview.subtitle, 'Your weekly work progress.');
    });

    test('an empty week leaves the ring undefined rather than at zero', () {
      expect(const WorkSummary.empty().weeklyPercent, isNull);
    });
  });

  group('Meetup', () {
    test('the count is scoped to today, matching the Period slot', () {
      final summary = PetalSummaryPresenter.meetup(
        MeetupSummary(
          countToday: 2,
          timingToday: TimingRange(
            start: DateTime(2026, 8, 13, 11),
            end: DateTime(2026, 8, 13, 16, 30),
          ),
        ),
      );

      expect(summary.stats[0].label, 'Meetups');
      expect(summary.stats[0].value, '2 Today');
      expect(summary.stats[1].label, 'Timing');
      expect(summary.stats[1].value, '11:00 – 16:30');
      expect(summary.stats[2].label, 'Period');
      expect(summary.stats[2].value, 'Today');
    });

    test('an empty day truthfully shows zero', () {
      final summary = PetalSummaryPresenter.meetup(const MeetupSummary.empty());

      expect(summary.stats[0].value, '0 Today');
      expect(summary.stats[1].value, PetalStat.emptyValue);
      expect(summary.stats[2].value, 'Today');
    });
  });

  group('Finance is unchanged', () {
    test('produces the same three slots and ring as before', () {
      final summary = PetalSummaryPresenter.finance(
        const FinanceSummary(goalCount: 3, percent: 17, left: 2400),
      );

      expect(summary.title, 'You Have 3 Goals');
      expect(summary.stats[0].value, '3 Active');
      expect(summary.stats[1].value, '17%');
      expect(summary.stats[2].value, '2400');
      expect(summary.overview.percent, 17);
    });

    test('nothing left to save blanks the slot, as before', () {
      final summary = PetalSummaryPresenter.finance(
        const FinanceSummary(goalCount: 1, percent: 100, left: 0),
      );
      expect(summary.stats[2].value, PetalStat.emptyValue);
    });
  });

  group('every petal produces the same shape', () {
    test('three slots, always, in every state', () {
      final summaries = [
        PetalSummaryPresenter.work(const WorkSummary.empty(), _now),
        PetalSummaryPresenter.health(const HealthSummary()),
        PetalSummaryPresenter.meetup(const MeetupSummary.empty()),
        PetalSummaryPresenter.finance(const FinanceSummary.empty()),
        PetalSummaryPresenter.relaxation(const RelaxationSummary.empty()),
      ];

      for (final summary in summaries) {
        expect(summary.stats, hasLength(3));
        expect(summary.overview.title, isNotEmpty);
      }
    });
  });
}
