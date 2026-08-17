import 'package:flutter_test/flutter_test.dart';
import 'package:main/dashboard/domain/models/petal_stat.dart';
import 'package:main/dashboard/domain/petal_value_formatter.dart';
import 'package:main/dashboard/domain/task_day_scope.dart';

final _now = DateTime(2026, 8, 13, 15);

void main() {
  group('signed difference', () {
    String diff(Duration d) => PetalValueFormatter.signedHours(d);

    test('a positive difference keeps its sign — the sign is the point', () {
      expect(diff(const Duration(hours: 2, minutes: 30)), '+2.5h');
      expect(diff(const Duration(hours: 3)), '+3h');
    });

    test('a negative difference reads as negative', () {
      expect(diff(const Duration(hours: -1)), '-1h');
      expect(diff(const Duration(hours: -2, minutes: -15)), '-2.3h');
    });

    test('a whole number drops the decimal', () {
      expect(diff(const Duration(hours: 4)), '+4h');
    });

    test('zero is unsigned', () {
      expect(diff(Duration.zero), '0h');
    });

    test('sub-hour differences round to one decimal', () {
      expect(diff(const Duration(minutes: 30)), '+0.5h');
      expect(diff(const Duration(minutes: -45)), '-0.8h');
    });
  });

  group('the Due slot', () {
    String due(DateTime at, {bool allDay = false}) =>
        PetalValueFormatter.due(at, now: _now, isAllDay: allDay);

    test('a deadline today shows the time', () {
      expect(due(DateTime(2026, 8, 13, 17, 30)), '17:30');
    });

    test('a deadline on another day shows a short date', () {
      expect(due(DateTime(2026, 8, 21, 17, 30)), '21 Aug');
    });

    test('an all-day task shows a date even when it falls today', () {
      // 23:59 is an artefact of how an undated task is stored, not something
      // the user ever typed. Solved in formatting, not in the model.
      expect(
        due(DateTime(2026, 8, 13, 23, 59, 59), allDay: true),
        '13 Aug',
      );
    });

    test('an all-day task on a future day also shows a date', () {
      expect(
        due(DateTime(2026, 8, 21, 23, 59, 59), allDay: true),
        '21 Aug',
      );
    });
  });

  group('the overdue state', () {
    test('carries the date so "how late" is answerable', () {
      final stat = PetalValueFormatter.overdueStat(
        'Due',
        DateTime(2026, 8, 11, 10),
        isAllDay: false,
      );

      expect(stat.value, 'Overdue 11 Aug');
      expect(stat.state, PetalStatState.overdue);
    });
  });

  group('timing range', () {
    test('renders as a padded 24-hour range', () {
      final range = TimingRange(
        start: DateTime(2026, 8, 13, 9),
        end: DateTime(2026, 8, 13, 18),
      );
      expect(PetalValueFormatter.timingRange(range), '09:00 – 18:00');
    });

    test('keeps minutes when they are not on the hour', () {
      final range = TimingRange(
        start: DateTime(2026, 8, 13, 8, 45),
        end: DateTime(2026, 8, 13, 17, 5),
      );
      expect(PetalValueFormatter.timingRange(range), '08:45 – 17:05');
    });
  });

  group('durations and counts', () {
    test('duration drops a zero component', () {
      expect(PetalValueFormatter.duration(const Duration(hours: 7)), '7h');
      expect(PetalValueFormatter.duration(const Duration(minutes: 45)), '45m');
      expect(
        PetalValueFormatter.duration(const Duration(hours: 7, minutes: 20)),
        '7h 20m',
      );
    });

    test('counts are thousands-separated', () {
      expect(PetalValueFormatter.count(7412), '7,412');
      expect(PetalValueFormatter.count(842), '842');
      expect(PetalValueFormatter.count(1000000), '1,000,000');
    });

    test('distance renders in km to one decimal', () {
      expect(PetalValueFormatter.km(4.23), '4.2 km');
      expect(PetalValueFormatter.km(10), '10.0 km');
    });
  });
}
