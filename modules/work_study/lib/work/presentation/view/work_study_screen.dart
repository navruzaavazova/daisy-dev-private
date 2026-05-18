import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';
import 'package:work_study/work/presentation/widgets/today_row.dart';
import 'package:work_study/work/presentation/widgets/work_bars.dart';

import '../../../localization/locale.dart';
import '../router/work_study_router.dart';
import '../widgets/work_task_widget.dart';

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
  static const double _paginationThreshold = 200;

  final ScrollController _scrollController = ScrollController();
  late DateTime _selectedDay;
  int _currentPage = 1;
  // Re-entrancy guard: prevents the near-bottom listener from firing a second
  // page request while one is still in flight.
  bool _isFetchingNextPage = false;

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _selectedDay = DateTime(today.year, today.month, today.day);
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _fetchForSelectedDay(page: 1);
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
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
    if (day == _selectedDay) return;
    _selectedDay = day;
    _isFetchingNextPage = false;
    _fetchForSelectedDay(page: 1);
  }

  void _onScroll() {
    if (_isFetchingNextPage) return;
    final position = _scrollController.position;
    if (position.pixels < position.maxScrollExtent - _paginationThreshold) {
      return;
    }
    final bloc = context.read<GetTasksBloc>();
    final state = bloc.state;
    if (state.isLoading || !state.hasNext) return;

    _isFetchingNextPage = true;
    _fetchForSelectedDay(page: _currentPage + 1);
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
            // Settle the re-entrancy guard the moment a request finishes,
            // success or failure.
            if (state.status != Statuses.loading) {
              _isFetchingNextPage = false;
            }
            // Pagination failure: list already has items, the next-page
            // fetch broke. Keep the loaded list visible, surface the error
            // as a snackbar, and roll back the page cursor so a subsequent
            // bottom-scroll retries the same page.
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
              controller: _scrollController,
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
                      tapCalendar: () =>
                          widget.router.navigateToWorkCalendar(context),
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
                    child: _ErrorView(
                      failure: state.error,
                      onRetry: () => _fetchForSelectedDay(page: 1),
                    ),
                  )
                else if (tasks.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: _EmptyView(),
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
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),
                  ),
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
              initialSelected: selectedDay,
              onSelected: onDaySelected,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Text(
          'No tasks for this day yet.',
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody14.copyWith(
            color: color.textColors.textGrey700,
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry, this.failure});

  final VoidCallback onRetry;
  final Failure? failure;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final message = failure?.toUserMessage() ?? "Couldn't load tasks.";
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGrey900,
              ),
            ),
            SizedBox(height: 12.h),
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
