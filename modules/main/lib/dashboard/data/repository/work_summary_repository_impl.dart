import 'package:actions/actions.dart';
import 'package:main/dashboard/domain/models/category_summaries.dart';
import 'package:main/dashboard/domain/models/day_window.dart';
import 'package:main/dashboard/domain/repository/work_summary_repository.dart';
import 'package:main/dashboard/domain/task_day_scope.dart';

/// Work petal, read through the same [GetTasksUseCase] the work screen uses.
///
/// Deliberately *not* `TaskStatsUseCase`, which the dashboard used before: that
/// feed returns per-day completed/notCompleted/total and nothing else, so
/// Timing and Due had no source and rendered as em dashes, and Status was
/// silently scoped to the week while its label read "Today".
class WorkSummaryRepositoryImpl implements WorkSummaryRepository {
  const WorkSummaryRepositoryImpl({required GetTasksUseCase getTasks})
      : _getTasks = getTasks;

  final GetTasksUseCase _getTasks;

  /// Bounded so a heavy account can't stall the card. A week of tasks plus a
  /// Bounded so a heavy account can't stall the card.
  static const int _pageSize = 100;

  /// The deadline queries are already narrowed and ordered by the backend, so a
  /// handful of rows is enough slack for ties and for tasks missing an end time.
  static const int _deadlinePageSize = 5;

  @override
  Future<WorkSummary> getSummary(DateTime now) async {
    final week = DashboardWindows.week(now);
    final today = DashboardWindows.today(now);

    // The week window feeds Status, Timing and the ring. Slot 2 is explicitly
    // *not* day-scoped, so it needs its own query — the week's tasks would only
    // ever surface this week's deadlines.
    final results = await Future.wait([
      _fetch(
        TasksQueryModel(
          startDateFrom: week.start,
          startDateTo: week.end,
          ordering: 'start_time',
          pageSize: _pageSize,
        ),
      ),
      // Soonest open deadline from today onward. Asked for as its own narrowed
      // query rather than by paging every open task: that ordered ascending by
      // end date, so an account carrying more than a page of missed deadlines
      // returned nothing but overdue rows, and the slot showed "Overdue" while a
      // deadline tomorrow sat just past the page boundary.
      _fetch(
        TasksQueryModel(
          status: _openStatus,
          endDateFrom: today.start,
          ordering: 'end_time',
          pageSize: _deadlinePageSize,
        ),
      ),
    ]);

    final weekTasks = results[0];
    // Only fall back to missed deadlines when nothing is upcoming — the same
    // precedence `TaskDayScope.nearestDue` applies, so this just avoids paying
    // for a query whose answer would be discarded.
    final deadlineCandidates =
        results[1].isNotEmpty ? results[1] : await _mostRecentlyMissed(now);

    final todayCompletion = TaskDayScope.completion(weekTasks, today);
    final weekCompletion = TaskDayScope.completion(weekTasks, week);

    final nearest = TaskDayScope.nearestDue(deadlineCandidates, now);

    return WorkSummary(
      completedToday: todayCompletion.completed,
      totalToday: todayCompletion.total,
      completedThisWeek: weekCompletion.completed,
      totalThisWeek: weekCompletion.total,
      nearestDue: nearest?.dueDate,
      nearestDueIsOverdue:
          nearest != null && TaskDayScope.isOverdue(nearest, now),
      nearestDueIsAllDay: nearest?.isAllDay ?? false,
      timingToday: TaskDayScope.timingRange(weekTasks, today),
    );
  }

  /// Matches what `TaskFlowSubmitter` writes on create.
  static const String _openStatus = 'not_completed';

  /// Open tasks whose deadline is on a prior day, most recent first — the same
  /// boundary `TaskDayScope.isOverdue` uses, so the two cannot disagree about
  /// what counts as missed.
  Future<List<TaskModel>> _mostRecentlyMissed(DateTime now) {
    return _fetch(
      TasksQueryModel(
        status: _openStatus,
        endDateTo: DateTime(now.year, now.month, now.day - 1),
        ordering: '-end_time',
        pageSize: _deadlinePageSize,
      ),
    );
  }

  Future<List<TaskModel>> _fetch(TasksQueryModel query) async {
    final result = await _getTasks(query);
    return result.fold(
      // Propagated so the petal can distinguish "we could not look" from "you
      // have nothing on". GetPetalSummaryUseCase turns this into an error card.
      onFailure: (failure) => throw failure,
      onSuccess: (page) => page.results,
    );
  }
}
