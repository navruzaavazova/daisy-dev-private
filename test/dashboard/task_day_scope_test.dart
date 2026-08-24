import 'package:actions/actions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/dashboard/domain/models/day_window.dart';
import 'package:main/dashboard/domain/task_day_scope.dart';

/// Thursday, mid-afternoon. Far enough into the day that "overdue" is a live
/// question for anything that ended this morning.
final _now = DateTime(2026, 8, 13, 15);

TaskModel _task({
  int id = 1,
  DateTime? start,
  DateTime? end,
  DateTime? due,
  bool completed = false,
  bool allDay = false,
}) =>
    TaskModel(
      id: id,
      title: 'Task $id',
      status: completed ? 'completed' : 'not_completed',
      isVoiceAdded: false,
      createdAt: _now,
      startTime: start,
      endTime: end,
      // Mirrors what TaskMapper does today: due falls back to the end time.
      dueDate: due ?? end,
      isAllDay: allDay,
    );

DateTime _at(int day, int hour, [int minute = 0]) =>
    DateTime(2026, 8, day, hour, minute);

void main() {
  final today = DashboardWindows.today(_now);
  final week = DashboardWindows.week(_now);

  group('the union predicate', () {
    test('a task scheduled today counts', () {
      final task = _task(start: _at(13, 9), end: _at(13, 10));
      expect(TaskDayScope.countsToward(task, today), isTrue);
    });

    test('a task due today but not scheduled today counts', () {
      // Only reachable once the backend separates the two fields; written now
      // so the behaviour is already correct when it does.
      final task = _task(start: _at(11, 9), end: _at(11, 10), due: _at(13, 17));
      expect(TaskDayScope.countsToward(task, today), isTrue);
    });

    test('a task on another day does not count', () {
      final task = _task(start: _at(14, 9), end: _at(14, 10));
      expect(TaskDayScope.countsToward(task, today), isFalse);
    });

    test('a task spanning midnight into today counts', () {
      final task = _task(start: _at(12, 23), end: _at(13, 1));
      expect(TaskDayScope.countsToward(task, today), isTrue);
    });

    test('a task that is both scheduled and due today is counted once', () {
      final task = _task(start: _at(13, 9), end: _at(13, 10), due: _at(13, 10));
      expect(TaskDayScope.within([task], today), hasLength(1));
    });
  });

  group('completion — Slot 1 and the weekly ring share one definition', () {
    final tasks = [
      _task(id: 1, start: _at(13, 9), end: _at(13, 10), completed: true),
      _task(id: 2, start: _at(13, 11), end: _at(13, 12)),
      _task(id: 3, start: _at(11, 9), end: _at(11, 10), completed: true),
      // Last week — outside both windows.
      _task(id: 4, start: _at(5, 9), end: _at(5, 10)),
    ];

    test('today counts only today', () {
      final result = TaskDayScope.completion(tasks, today);
      expect(result.completed, 1);
      expect(result.total, 2);
    });

    test('the week counts the week, under the same predicate', () {
      final result = TaskDayScope.completion(tasks, week);
      expect(result.completed, 2);
      expect(result.total, 3);
    });

    test('an overdue task from a previous day is not in today\'s denominator',
        () {
      // The permanent 0/43 guilt counter this rule exists to prevent.
      final withOverdue = [
        ...tasks,
        for (var i = 0; i < 40; i++)
          _task(id: 100 + i, start: _at(1, 9), end: _at(1, 10)),
      ];
      expect(TaskDayScope.completion(withOverdue, today).total, 2);
    });
  });

  group('timing range — scheduled-with-times only', () {
    test('spans earliest start to latest end', () {
      final range = TaskDayScope.timingRange([
        _task(id: 1, start: _at(13, 11), end: _at(13, 12)),
        _task(id: 2, start: _at(13, 9), end: _at(13, 10)),
        _task(id: 3, start: _at(13, 14), end: _at(13, 18)),
      ], today);

      expect(range!.start, _at(13, 9));
      expect(range.end, _at(13, 18));
    });

    test('an all-day task contributes nothing to the range', () {
      // Including it would report a day running 00:00–23:59 on the strength of
      // one task the user never gave a time to.
      final range = TaskDayScope.timingRange([
        _task(id: 1, start: _at(13, 9), end: _at(13, 10)),
        _task(id: 2, start: _at(13, 0), end: _at(13, 23, 59), allDay: true),
      ], today);

      expect(range!.start, _at(13, 9));
      expect(range.end, _at(13, 10));
    });

    test('null when no task today carries times', () {
      final range = TaskDayScope.timingRange([
        _task(id: 1, start: _at(13, 0), end: _at(13, 23, 59), allDay: true),
        _task(id: 2, end: _at(13, 17)),
      ], today);

      expect(range, isNull);
    });

    test('null when there are no tasks at all', () {
      expect(TaskDayScope.timingRange(const [], today), isNull);
    });
  });

  group('nearest due — forward-looking, unrestricted by day', () {
    test('picks the soonest upcoming deadline, however far out', () {
      final nearest = TaskDayScope.nearestDue([
        _task(id: 1, end: _at(20, 12)),
        _task(id: 2, end: _at(15, 9)),
        _task(id: 3, end: _at(28, 9)),
      ], _now);

      expect(nearest!.id, 2);
    });

    test('ignores completed tasks', () {
      final nearest = TaskDayScope.nearestDue([
        _task(id: 1, end: _at(15, 9), completed: true),
        _task(id: 2, end: _at(20, 9)),
      ], _now);

      expect(nearest!.id, 2);
    });

    test('a today deadline already past this morning still counts as upcoming',
        () {
      // Restricted overdue: same-day is not overdue while due is derived from
      // the end time, so 09:00 today is still the nearest deadline at 15:00.
      final nearest = TaskDayScope.nearestDue([
        _task(id: 1, end: _at(13, 9)),
        _task(id: 2, end: _at(14, 9)),
      ], _now);

      expect(nearest!.id, 1);
      expect(TaskDayScope.isOverdue(nearest, _now), isFalse);
    });

    test('falls back to the most recent miss only when nothing is upcoming',
        () {
      final nearest = TaskDayScope.nearestDue([
        _task(id: 1, end: _at(3, 9)),
        _task(id: 2, end: _at(11, 9)),
      ], _now);

      // The most recent miss, not the oldest — the oldest would pin the slot to
      // the user's most ancient unfinished task forever.
      expect(nearest!.id, 2);
      expect(TaskDayScope.isOverdue(nearest, _now), isTrue);
    });

    test('an upcoming deadline wins over an old miss', () {
      final nearest = TaskDayScope.nearestDue([
        _task(id: 1, end: _at(3, 9)),
        _task(id: 2, end: _at(14, 9)),
      ], _now);

      expect(nearest!.id, 2);
      expect(TaskDayScope.isOverdue(nearest, _now), isFalse);
    });

    test('null when no incomplete task carries a due date', () {
      final nearest = TaskDayScope.nearestDue([
        _task(id: 1, end: _at(15, 9), completed: true),
        TaskModel(
          id: 2,
          title: 'No dates',
          status: 'not_completed',
          isVoiceAdded: false,
          createdAt: _now,
        ),
      ], _now);

      expect(nearest, isNull);
    });
  });

  group('overdue is restricted to prior days while due is derived', () {
    test('this morning\'s unfinished task is not overdue at 3pm', () {
      final task = _task(start: _at(13, 9), end: _at(13, 10));
      expect(TaskDayScope.isOverdue(task, _now), isFalse);
    });

    test('yesterday\'s unfinished task is overdue', () {
      final task = _task(start: _at(12, 9), end: _at(12, 10));
      expect(TaskDayScope.isOverdue(task, _now), isTrue);
    });

    test('a completed task is never overdue', () {
      final task = _task(start: _at(12, 9), end: _at(12, 10), completed: true);
      expect(TaskDayScope.isOverdue(task, _now), isFalse);
    });
  });

  group('week windows start on Monday', () {
    test('matches the convention used everywhere else in the app', () {
      expect(week.start, DateTime(2026, 8, 10));
      expect(week.start.weekday, DateTime.monday);
      expect(week.end, DateTime(2026, 8, 16, 23, 59, 59));
    });

    test('Sunday belongs to the week that began six days earlier', () {
      final sunday = DashboardWindows.week(DateTime(2026, 8, 16, 12));
      expect(sunday.start, DateTime(2026, 8, 10));
    });

    test('a week spanning a year boundary walks back correctly', () {
      // Thursday 1 Jan 2026 belongs to the week starting Monday 29 Dec 2025.
      final week = DashboardWindows.week(DateTime(2026, 1, 1, 9));
      expect(week.start, DateTime(2025, 12, 29));
      expect(week.end, DateTime(2026, 1, 4, 23, 59, 59));
    });
  });

  group('day windows are calendar arithmetic, not fixed durations', () {
    // `subtract(Duration(days: n))` counts hours, so crossing a daylight-saving
    // boundary lands on 23:00 of the day before. That silently moved a week's
    // start onto Sunday and, worse, made the health cache read and write under
    // the wrong date key, since the key is derived from the window's start.
    test('every window starts at local midnight', () {
      final days = DashboardWindows.lastSevenDays(DateTime(2026, 3, 3, 14, 30));
      for (final day in days) {
        expect(day.start.hour, 0);
        expect(day.start.minute, 0);
        expect(day.start.second, 0);
      }
      expect(DashboardWindows.week(DateTime(2026, 3, 3, 14, 30)).start.hour, 0);
    });

    test('the seven days are consecutive and end with today', () {
      final days = DashboardWindows.lastSevenDays(DateTime(2026, 3, 3, 14, 30));

      expect(days, hasLength(7));
      expect(days.first.start, DateTime(2026, 2, 25));
      expect(days.last.start, DateTime(2026, 3, 3));
      // Walks back across a month boundary without skipping or repeating a day.
      expect(
        days.map((d) => d.start).toList(),
        [
          DateTime(2026, 2, 25),
          DateTime(2026, 2, 26),
          DateTime(2026, 2, 27),
          DateTime(2026, 2, 28),
          DateTime(2026, 3, 1),
          DateTime(2026, 3, 2),
          DateTime(2026, 3, 3),
        ],
      );
    });

    test('crossing a year boundary backwards is exact', () {
      final days = DashboardWindows.lastSevenDays(DateTime(2026, 1, 2, 8));
      expect(days.first.start, DateTime(2025, 12, 27));
      expect(days.last.start, DateTime(2026, 1, 2));
    });

    test('each window ends one second before the next begins', () {
      final days = DashboardWindows.lastSevenDays(DateTime(2026, 3, 3, 14, 30));
      for (var i = 0; i < days.length - 1; i++) {
        expect(
          days[i].end.add(const Duration(seconds: 1)),
          days[i + 1].start,
        );
      }
    });
  });
}
