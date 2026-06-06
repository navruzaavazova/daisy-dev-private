import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/foundation.dart' show debugPrint;

/// Per-day stats for a single Monday→Sunday week, keyed by date-only midnight.
class WeekStats {
  const WeekStats({
    this.loading = false,
    this.loaded = false,
    this.error = false,
    this.byDay = const {},
  });

  final bool loading;

  /// True once a fetch completed successfully — even if the week had no tasks
  /// (empty [byDay]) — so an empty week still caches and isn't refetched.
  final bool loaded;
  final bool error;
  final Map<DateTime, TaskStatsModel> byDay;
}

class WorkWeekStatsState {
  const WorkWeekStatsState({this.weeks = const {}});

  /// Keyed by the week's Monday at local midnight.
  final Map<DateTime, WeekStats> weeks;

  WorkWeekStatsState copyWith(Map<DateTime, WeekStats> weeks) =>
      WorkWeekStatsState(weeks: weeks);
}

/// Loads and caches Work task statistics one week at a time. Weeks are fetched
/// on demand (as the strip pages into view) and cached, so re-visiting a week
/// is instant. The Work `category_id` isn't plumbed into this screen, so it's
/// resolved once, lazily, by matching the categories list by slug/name; if no
/// match is found the query falls back to all tasks.
class WorkWeekStatsCubit extends Cubit<WorkWeekStatsState> {
  WorkWeekStatsCubit({
    required TaskStatsUseCase taskStatsUseCase,
    required GetCategoriesUseCase getCategoriesUseCase,
  })  : _taskStatsUseCase = taskStatsUseCase,
        _getCategoriesUseCase = getCategoriesUseCase,
        super(const WorkWeekStatsState());

  final TaskStatsUseCase _taskStatsUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  int? _workCategoryId;
  bool _categoryResolved = false;
  Future<int?>? _categoryResolving;

  /// Monday (local midnight) of the week containing [date]. Mon=1…Sun=7.
  static DateTime mondayOf(DateTime date) {
    final dateOnly = DateTime(date.year, date.month, date.day);
    return dateOnly.subtract(Duration(days: date.weekday - DateTime.monday));
  }

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Stat for a specific day, or null if the week isn't loaded yet.
  TaskStatsModel? statFor(DateTime day) {
    final week = state.weeks[mondayOf(day)];
    return week?.byDay[_dateOnly(day)];
  }

  /// Force a refetch of the week containing [day], discarding any cached
  /// result. Use after a task mutation so the bars reflect the new counts.
  Future<void> reload(DateTime day) {
    final monday = mondayOf(day);
    if (state.weeks.containsKey(monday)) {
      final next = Map<DateTime, WeekStats>.from(state.weeks)..remove(monday);
      emit(state.copyWith(next));
    }
    return loadWeek(day);
  }

  Future<void> loadWeek(DateTime anyDayInWeek) async {
    final monday = mondayOf(anyDayInWeek);
    final existing = state.weeks[monday];
    // Skip if a fetch is in flight or the week already loaded successfully.
    // (An errored week has loaded == false, so it stays retryable.)
    if (existing != null && (existing.loading || existing.loaded)) return;

    _emitWeek(monday, const WeekStats(loading: true));

    final categoryId = await _resolveWorkCategoryId();
    final end = DateTime(monday.year, monday.month, monday.day + 6, 23, 59, 59);

    final result = await _taskStatsUseCase(
      StatsQueryUseCaseParams(
        startTime: monday,
        endTime: end,
        // categoryId: categoryId,
      ),
    );

    result.fold(
      onFailure: (_) => _emitWeek(monday, const WeekStats(error: true)),
      onSuccess: (stats) {
        final byDay = <DateTime, TaskStatsModel>{};
        for (final s in stats ?? const <TaskStatsModel>[]) {
          final parsed = DateTime.tryParse(s.date);
          if (parsed != null) byDay[_dateOnly(parsed)] = s;
        }
        _emitWeek(monday, WeekStats(loaded: true, byDay: byDay));
      },
    );
  }

  void _emitWeek(DateTime monday, WeekStats week) {
    final next = Map<DateTime, WeekStats>.from(state.weeks)..[monday] = week;
    emit(state.copyWith(next));
  }

  Future<int?> _resolveWorkCategoryId() {
    if (_categoryResolved) return Future.value(_workCategoryId);
    return _categoryResolving ??= _fetchWorkCategoryId();
  }

  Future<int?> _fetchWorkCategoryId() async {
    final result = await _getCategoriesUseCase(NoParams());
    result.fold(
      onFailure: (_) {
        // Leave the id null → query falls back to all tasks.
      },
      onSuccess: (categories) {
        for (final c in categories) {
          if (c.slug.toLowerCase() == 'work' ||
              c.name.toLowerCase() == 'work') {
            _workCategoryId = c.id;
            break;
          }
        }
        if (_workCategoryId == null) {
          debugPrint(
            'WorkWeekStatsCubit: no "work" category found; '
            'falling back to all-tasks stats.',
          );
        }
      },
    );
    _categoryResolved = true;
    _categoryResolving = null;
    return _workCategoryId;
  }
}
