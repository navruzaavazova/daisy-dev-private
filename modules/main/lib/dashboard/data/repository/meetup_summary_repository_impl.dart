import 'package:actions/actions.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/models/day_window.dart';
import 'package:main/dashboard/domain/repository/meetup_summary_repository.dart';
import 'package:main/dashboard/domain/task_day_scope.dart';

/// Meet-up petal (the green one), scoped to today.
///
/// The count used to be "upcoming, ever", which contradicted the card's own
/// `Period: Today` slot with no way for the user to notice. All three slots now
/// describe the same day.
class MeetupSummaryRepositoryImpl implements MeetupSummaryRepository {
  const MeetupSummaryRepositoryImpl({
    required GetEventsListUseCase getEvents,
    required GetDashboardUseCase getFamilyDashboard,
  })  : _getEvents = getEvents,
        _getFamilyDashboard = getFamilyDashboard;

  final GetEventsListUseCase _getEvents;

  /// Feeds the ring only. Kept as-is: the ring's meaning is unchanged.
  final GetDashboardUseCase _getFamilyDashboard;

  /// Family/meet-ups. The backend has no stable identifier for categories, so
  /// this numeric id is the same one `FamilyScreen` and `FamilyRefreshController`
  /// use.
  static const String _familyCategory = '3';

  static const int _pageSize = 100;

  static const Set<String> _hiddenStatuses = {
    'completed',
    'deleted',
    'cancelled',
  };

  @override
  Future<MeetupSummary> getSummary(DateTime now) async {
    final today = DashboardWindows.today(now);

    final events = await _todaysEvents(today);

    final range = _timingRange(events, today);

    return MeetupSummary(
      countToday: events.length,
      timingToday: range,
      weeklyPercent: await _weeklyPercent(now),
    );
  }

  Future<List<EventResponseModel>> _todaysEvents(DayWindow today) async {
    final result = await _getEvents(
      EventQueryUseCaseParams(
        category: _familyCategory,
        startDateFrom: _yyyyMmDd(today.start),
        startDateTo: _yyyyMmDd(today.end),
        ordering: 'start_time',
        pageSize: _pageSize,
        page: 1,
      ),
    );

    return result.fold(
      onFailure: (failure) => throw failure,
      onSuccess: (page) => page.results.where((event) {
        final start = event.startTime?.toLocal();
        if (start == null) return false;
        if (!today.contains(start)) return false;
        return !_hiddenStatuses.contains(event.status?.toLowerCase());
      }).toList(growable: false),
    );
  }

  /// Same semantics as Work's Timing slot: when the day physically runs.
  /// Events without both ends contribute nothing to a range.
  TimingRange? _timingRange(List<EventResponseModel> events, DayWindow today) {
    DateTime? earliest;
    DateTime? latest;

    for (final event in events) {
      final start = event.startTime?.toLocal();
      final end = event.endTime?.toLocal();
      if (start == null || end == null) continue;
      if (earliest == null || start.isBefore(earliest)) earliest = start;
      if (latest == null || end.isAfter(latest)) latest = end;
    }

    if (earliest == null || latest == null) return null;
    return TimingRange(start: earliest, end: latest);
  }

  /// Unchanged from the previous implementation: target vs actual across the
  /// week's family activity.
  Future<double?> _weeklyPercent(DateTime now) async {
    final week = DashboardWindows.week(now);
    final result = await _getFamilyDashboard(
      DashboardParams(startTime: week.start, endTime: week.end),
    );

    return result.fold(
      // The ring is an enhancement on top of the count — a failure here must
      // not blank a card whose three slots resolved fine.
      onFailure: (_) => null,
      onSuccess: (data) {
        var target = 0.0;
        var actual = 0.0;
        for (final activity in data.activity) {
          target += activity.target;
          actual += activity.actual;
        }
        if (target <= 0) return null;
        return ((actual / target) * 100).clamp(0, 100).toDouble();
      },
    );
  }

  static String _yyyyMmDd(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
