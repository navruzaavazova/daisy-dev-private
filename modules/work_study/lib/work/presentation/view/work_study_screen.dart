import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:work_study/work_study.dart';


class WorkStudyScreen extends StatefulWidget {
  const WorkStudyScreen({
    super.key,
    required this.router,
  });
  final WorkStudyRouter router;

  @override
  State<WorkStudyScreen> createState() => _WorkStudyScreenState();
}

class _WorkStudyScreenState extends State<WorkStudyScreen> {
  static const int _pageSize = 20;

  // Large center page so the week strip can scroll many weeks in either
  // direction. Page N maps to the week starting [_baseMonday] + (N - _basePage)
  // weeks.
  static const int _basePage = 10000;

  late final TaskPaginationController _paginator;
  late final PageController _weekController;
  late final DateTime _baseMonday;
  late DateTime _selectedDay;

  /// Выбранный день — это «сегодня», а не дата, которую пользователь выбрал
  /// сам. Пока это так, после полуночи выбор переезжает на новое «сегодня».
  ///
  /// Без этого `_selectedDay` фиксировался один раз в initState: экран живёт в
  /// стеке, и задача, созданная через «+» после полуночи, получала вчерашнюю
  /// дату — шаг выбора даты пропускался, а чип честно писал «Yesterday».
  /// Явно выбранный день (например, пятница для планирования) не трогаем.
  bool _followsToday = true;

  /// Сворачивание приложения на ночь не проходит через [Updater] — он ловит
  /// только возврат на экран внутри навигации.
  late final AppLifecycleListener _lifecycle;
  int _currentPage = 1;
  int _lastStatsTick = 0;

  /// Тик пробрасывается в [MainTopBar] → [UnreadCountBadge]; бампаем его в
  /// [_refreshOnReturn], чтобы счётчик обновился при возврате на экран.
  final ValueNotifier<int> _notificationRefresh = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _selectedDay = DateTime(today.year, today.month, today.day);
    _baseMonday = WorkWeekStatsCubit.mondayOf(today);
    _lifecycle = AppLifecycleListener(onResume: _rollToTodayIfFollowing);
    _weekController = PageController(initialPage: _basePage);
    _paginator = TaskPaginationController(
      onLoadMore: () => _fetchForSelectedDay(page: _currentPage + 1),
      canLoadMore: () {
        final s = context.read<GetTasksBloc>().state;
        return !s.isLoading && s.hasNext;
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _fetchForSelectedDay(page: 1);
      _loadWeek(_selectedDay);
    });
  }

  @override
  void dispose() {
    _paginator.dispose();
    _lifecycle.dispose();
    _weekController.dispose();
    _notificationRefresh.dispose();
    super.dispose();
  }

  /// Load stats for the week containing [day] only. The cubit caches and
  /// de-dupes per week, so re-entrancy (initState + the pager's first settle)
  /// makes at most one network call per week — no neighbor prefetch, so landing
  /// fires a single `/stats/tasks/` request.
  void _loadWeek(DateTime day) =>
      context.read<WorkWeekStatsCubit>().loadWeek(day);

  int _pageForDay(DateTime day) {
    final monday = WorkWeekStatsCubit.mondayOf(day);
    final weeks = (monday.difference(_baseMonday).inDays / 7).round();
    return _basePage + weeks;
  }

  void _fetchForSelectedDay({required int page}) {
    _currentPage = page;
    context.read<GetTasksBloc>().add(
          FetchTasksEvent(
            page: page,
            pageSize: _pageSize,
            startDateFrom: _selectedDay,
            startDateTo: _selectedDay,
          ),
        );
  }

  static DateTime _todayDate() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// Переносит выбор на новое «сегодня», если он за ним следовал, а сутки
  /// сменились. Возвращает true, если день сменился (и загрузка уже запущена).
  bool _rollToTodayIfFollowing() {
    if (!mounted || !_followsToday) return false;
    final today = _todayDate();
    if (today == _selectedDay) return false;
    _onDaySelected(today);
    return true;
  }

  void _onDaySelected(DateTime day) {
    final normalized = DateTime(day.year, day.month, day.day);
    _followsToday = normalized == _todayDate();
    if (normalized == _selectedDay) return;
    // setState so the strip repaints the new selection — covers bar taps and a
    // day returned from the calendar screen.
    setState(() => _selectedDay = normalized);
    _jumpToWeekOf(normalized);
    _paginator.release();
    _fetchForSelectedDay(page: 1);
  }

  /// Animate the week pager to the week containing [day] (no-op if already
  /// there). Used when a date is picked from the month calendar.
  void _jumpToWeekOf(DateTime day) {
    if (!_weekController.hasClients) return;
    final target = _pageForDay(day);
    if (_weekController.page?.round() == target) return;
    _weekController.animateToPage(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _onWeekChanged(DateTime weekStart) => _loadWeek(weekStart);

  /// Open the edit/delete bottom sheet. Any mutation there → reload the day's
  /// tasks and refresh the week bars.
  Future<void> _openTask(TaskModel task) async {
    final outcome = await showTaskDetailSheet(context, task);
    if (outcome != null && mounted) {
      _paginator.release();
      _fetchForSelectedDay(page: 1);
      context.read<WorkWeekStatsCubit>().reload(_selectedDay);
    }
  }

  Future<void> _openCalendar() async {
    final picked = await widget.router.navigateToWorkCalendar(context);
    if (picked != null) _onDaySelected(picked);
  }

  /// "Today" when the selection is today, else the selected date like
  /// "12th Jan, Tue".
  String _headerTitle(String todayLabel) {
    final now = DateTime.now();
    if (_selectedDay.year == now.year &&
        _selectedDay.month == now.month &&
        _selectedDay.day == now.day) {
      return todayLabel;
    }
    final d = _selectedDay.day;
    return '$d${_ordinalSuffix(d)} ${DateFormat('MMM, EEE').format(_selectedDay)}';
  }

  static String _ordinalSuffix(int n) {
    if (n >= 11 && n <= 13) return 'th';
    switch (n % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  /// Re-fetch the selected day's tasks and its week stats when returning to
  /// this screen (e.g. after creating a task in the flow). Wired to
  /// [Updater.onResume].
  void _refreshOnReturn() {
    // Если сутки сменились, перенос на «сегодня» сам перезагружает список.
    if (!_rollToTodayIfFollowing()) {
      _paginator.release();
      _fetchForSelectedDay(page: 1);
    }
    context.read<WorkWeekStatsCubit>().reload(_selectedDay);
    _notificationRefresh.value++;
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    return Updater(
      onResume: _refreshOnReturn,
      child: Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: MainTopBar(
        title: locale.work,
        onBackPressed: () => widget.router.navigateToBack(context),
        isNotificationEnabled: true,
        onNotificationTap: () => widget.router.navigateToNotifications(context),
        notificationRefresh: _notificationRefresh,
      ),
      body: SafeArea(
        top: false,
        child: BlocConsumer<GetTasksBloc, GetTasksState>(
          listenWhen: (prev, next) =>
              prev.loadedCount != next.loadedCount ||
              prev.status != next.status ||
              prev.statsDirtyTick != next.statsDirtyTick ||
              prev.error != next.error,
          listener: (context, state) {
            if (state.status != Statuses.loading) {
              _paginator.release();
            }
            // A swipe complete/delete succeeded → refresh the week bars.
            if (state.statsDirtyTick != _lastStatsTick) {
              _lastStatsTick = state.statsDirtyTick;
              context.read<WorkWeekStatsCubit>().reload(_selectedDay);
            }
            final isPaginationError = state.hasError &&
                (state.tasks?.results.isNotEmpty ?? false);
            if (isPaginationError) {
              if (_currentPage > 1) _currentPage -= 1;
              final failure = state.error;
              if (failure != null) {
                context.showFailureSnackBar(
                  failure,
                  action: SnackBarAction(
                    label: 'Retry',
                    onPressed: () =>
                        _fetchForSelectedDay(page: _currentPage + 1),
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            final tasks = state.tasks?.results ?? const <TaskModel>[];
            final showInitialSpinner =
                state.isLoading && tasks.isEmpty;
            final showTrailingSpinner =
                state.isLoading && tasks.isNotEmpty && state.hasNext;

            return SlidableAutoCloseBehavior(
              child: CustomScrollView(
              controller: _paginator,
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(
                    top: 24.h,
                    left: 26.w,
                    right: 26.w,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: _BarsCard(
                      title: _headerTitle(locale.today),
                      tapPlus: () {
                        // В момент нажатия, а не по состоянию с момента
                        // открытия экрана: иначе после полуночи задача
                        // уезжала на вчера.
                        _rollToTodayIfFollowing();
                        widget.router.navigateToTasksInteraction(
                          context,
                          initialDate: _selectedDay,
                        );
                      },
                      tapCalendar: _openCalendar,
                      weekController: _weekController,
                      basePage: _basePage,
                      baseMonday: _baseMonday,
                      selectedDay: _selectedDay,
                      onDaySelected: _onDaySelected,
                      onWeekChanged: _onWeekChanged,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(
                    top: 20.h,
                    bottom: 10.h,
                    left: 26.w,
                    right: 26.w,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      locale.taskList,
                      style: textStyle.heading.cDSBHead30,
                    ),
                  ),
                ),
                if (showInitialSpinner)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.hasError && tasks.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: TaskErrorView(
                      failure: state.error,
                      onRetry: () => _fetchForSelectedDay(page: 1),
                    ),
                  )
                else if (tasks.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: TaskEmptyView(message: 'No tasks for this day yet.'),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 26.w),
                    sliver: SliverList.builder(
                      itemCount: tasks.length,
                      itemBuilder: (_, i) {
                        final task = tasks[i];
                        return SwipeableTaskTile(
                          key: ValueKey(task.id),
                          task: task,
                          onTap: () => _openTask(task),
                          onConfirm: () => context
                              .read<GetTasksBloc>()
                              .add(CompleteTaskEvent(task.id)),
                          onDelete: () => context
                              .read<GetTasksBloc>()
                              .add(DeleteTaskEvent(task.id)),
                        );
                      },
                    ),
                  ),
                if (showTrailingSpinner)
                  const SliverToBoxAdapter(child: TaskTrailingLoader()),
                SliverPadding(padding: EdgeInsets.only(bottom: 24.h)),
              ],
              ),
            );
          },
        ),
      ),
      ),
    );
  }
}

class _BarsCard extends StatelessWidget {
  const _BarsCard({
    required this.title,
    required this.tapPlus,
    required this.tapCalendar,
    required this.weekController,
    required this.basePage,
    required this.baseMonday,
    required this.selectedDay,
    required this.onDaySelected,
    required this.onWeekChanged,
  });

  final String title;
  final VoidCallback tapPlus;
  final VoidCallback tapCalendar;
  final PageController weekController;
  final int basePage;
  final DateTime baseMonday;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onDaySelected;
  final ValueChanged<DateTime> onWeekChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return CommonContainer(
      borderRadius: 12.8.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.button.bgSub,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.6.h, horizontal: 14.w),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 10.4.h,
                right: 11.w,
                bottom: 17.h,
              ),
              child: TodayRow(
                title: title,
                tapPlus: tapPlus,
                tapCalendar: tapCalendar,
              ),
            ),
            SingleLine(
              width: double.infinity,
              height: 1,
              color: color.button.bgGrey200,
            ),
            SizedBox(height: 16.h),
            WeekPager(
              controller: weekController,
              basePage: basePage,
              baseMonday: baseMonday,
              selectedDay: selectedDay,
              onDaySelected: onDaySelected,
              onWeekChanged: onWeekChanged,
            ),
          ],
        ),
      ),
    );
  }
}
