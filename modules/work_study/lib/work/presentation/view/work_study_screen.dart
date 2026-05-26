import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work/presentation/widgets/widgets.dart';

import '../../../localization/locale.dart';
import '../router/work_study_router.dart';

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

  late final TaskPaginationController _paginator;
  late DateTime _selectedDay;
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _selectedDay = DateTime(today.year, today.month, today.day);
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
    });
  }

  @override
  void dispose() {
    _paginator.dispose();
    super.dispose();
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

  void _onDaySelected(DateTime day) {
    final normalized = DateTime(day.year, day.month, day.day);
    if (normalized == _selectedDay) return;
    // setState so the bar strip rebuilds with the new selection (it's keyed
    // on _selectedDay) — covers both bar taps and a day returned from the
    // calendar screen.
    setState(() => _selectedDay = normalized);
    _paginator.release();
    _fetchForSelectedDay(page: 1);
  }

  Future<void> _openCalendar() async {
    final picked = await widget.router.navigateToWorkCalendar(context);
    if (picked != null) _onDaySelected(picked);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: color.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.work,
        onBackPressed: () => widget.router.navigateToBack(context),
        icon: Padding(
          padding: EdgeInsets.all(17),
          child: asset.workNotificationRed.svg(width: 18.w, height: 18.h),
        ),
      ),
      body: SafeArea(
        top: false,
        child: BlocConsumer<GetTasksBloc, GetTasksState>(
          listenWhen: (prev, next) =>
              prev.loadedCount != next.loadedCount ||
              prev.status != next.status,
          listener: (context, state) {
            if (state.status != Statuses.loading) {
              _paginator.release();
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

            return CustomScrollView(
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
                      tapPlus: () =>
                          widget.router.navigateToTasksInteraction(context),
                      tapCalendar: _openCalendar,
                      selectedDay: _selectedDay,
                      onDaySelected: _onDaySelected,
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
                      itemBuilder: (_, i) => WorkTaskWidget(
                        key: ValueKey(tasks[i].id),
                        task: tasks[i],
                      ),
                    ),
                  ),
                if (showTrailingSpinner)
                  const SliverToBoxAdapter(child: TaskTrailingLoader()),
                SliverPadding(padding: EdgeInsets.only(bottom: 24.h)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BarsCard extends StatelessWidget {
  const _BarsCard({
    required this.tapPlus,
    required this.tapCalendar,
    required this.selectedDay,
    required this.onDaySelected,
  });

  final VoidCallback tapPlus;
  final VoidCallback tapCalendar;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onDaySelected;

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
              child: TodayRow(tapPlus: tapPlus, tapCalendar: tapCalendar),
            ),
            SingleLine(
              width: double.infinity,
              height: 1,
              color: color.button.bgGrey200,
            ),
            SizedBox(height: 16.h),
            WorkBars(
              key: ValueKey(selectedDay),
              initialSelected: selectedDay,
              onSelected: onDaySelected,
            ),
          ],
        ),
      ),
    );
  }
}

