import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

final _now = DateTime(2026, 7, 10, 12);

SnapshotItem _dueAt(DateTime end) => SnapshotItem(
      category: SnapCategory.work,
      kind: SnapItemKind.task,
      title: 'Thing',
      nav: NavTargetKind.workList,
      urgency: SnapUrgency.none,
      end: end,
    );

String _label(Duration fromNow) =>
    relativeLabel(_dueAt(_now.add(fromNow)), _now);

void main() {
  group('relativeLabel reasons in days AND weeks', () {
    test('sub-day scale is unchanged', () {
      expect(_label(const Duration(minutes: 30)), 'in 30m');
      expect(_label(const Duration(hours: 3)), 'in 3h');
    });

    test('day scale, up to a week', () {
      expect(_label(const Duration(days: 1)), 'tomorrow');
      expect(_label(const Duration(days: 3)), 'in 3d');
      expect(_label(const Duration(days: 6)), 'in 6d');
    });

    test('a week or more is phrased in weeks', () {
      // The brief: "we collect and estimate in terms of weeks and days".
      expect(_label(const Duration(days: 7)), 'in 1w');
      expect(_label(const Duration(days: 10)), 'in 1w');
      expect(_label(const Duration(days: 14)), 'in 2w');
    });

    test('overdue also scales to weeks', () {
      expect(_label(const Duration(hours: -2)), '2h overdue');
      expect(_label(const Duration(days: -3)), '3d overdue');
      expect(_label(const Duration(days: -7)), '1w overdue');
      expect(_label(const Duration(days: -15)), '2w overdue');
    });
  });

  group('the window actually reaches next week', () {
    test('spans one week back and two weeks forward', () {
      final window = SnapshotWindow.around(_now);

      expect(window.start, _now.subtract(const Duration(days: 7)));
      expect(window.end, _now.add(const Duration(days: 14)));
    });

    test('an item 10 days out is fetched AND rankable', () {
      final window = SnapshotWindow.around(_now);
      final nextWeek = _now.add(const Duration(days: 10));

      // Inside the fetch window...
      expect(nextWeek.isBefore(window.end), isTrue);

      // ...and ranked as upcoming, not silently sorted last as `none`.
      final urgency = computeUrgency(now: _now, end: nextWeek);
      expect(urgency, SnapUrgency.upcoming);
    });

    test('urgency tiers still hold at the short end', () {
      expect(
        computeUrgency(now: _now, end: _now.subtract(const Duration(hours: 1))),
        SnapUrgency.overdue,
      );
      expect(
        computeUrgency(now: _now, end: _now.add(const Duration(hours: 2))),
        SnapUrgency.soon,
      );
      expect(
        computeUrgency(
          now: _now,
          end: _now.add(const Duration(hours: 2)),
          completed: true,
        ),
        SnapUrgency.none,
      );
    });
  });
}
