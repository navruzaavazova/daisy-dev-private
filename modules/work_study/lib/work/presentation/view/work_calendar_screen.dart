import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../localization/locale.dart';
import '../widgets/widgets.dart';

class WorkCalendarScreen extends StatefulWidget {
  const WorkCalendarScreen({super.key});

  @override
  State<WorkCalendarScreen> createState() => _WorkCalendarScreenState();
}

class _WorkCalendarScreenState extends State<WorkCalendarScreen>
    with TickerProviderStateMixin {
  static const int _pageSize = 20;

  late final TaskPaginationController _paginator;
  late final AnimationController _listFadeController;
  late final Animation<double> _listFade;
  late final TabController _tabController;
  TaskStatusTab _tab = TaskStatusTab.all;
  int _currentPage = 1;
  bool _fadeOnNextLoad = false;

  @override
  void initState() {
    super.initState();
    _paginator = TaskPaginationController(
      onLoadMore: () => _fetch(page: _currentPage + 1),
      canLoadMore: () {
        final s = context.read<GetTasksBloc>().state;
        return !s.isLoading && s.hasNext;
      },
    );
    _listFadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
      value: 1,
    );
    _listFade = CurvedAnimation(
      parent: _listFadeController,
      curve: Curves.easeOut,
    );
    _tabController = TabController(
      length: TaskStatusTab.values.length,
      vsync: this,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fetch(page: 1);
    });
  }

  @override
  void dispose() {
    _paginator.dispose();
    _listFadeController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _fetch({required int page}) {
    _currentPage = page;
    if (page == 1) _fadeOnNextLoad = true;
    context.read<GetTasksBloc>().add(
          FetchTasksEvent(
            page: page,
            pageSize: _pageSize,
            status: _tab.query,
            ordering: '-start_time',
          ),
        );
  }

  void _onTabSelected(TaskStatusTab tab) {
    if (tab == _tab) return;
    setState(() => _tab = tab);
    _paginator.release();
    _fetch(page: 1);
  }

  void _onDatePicked(DateTime date) {
    Navigator.of(context).pop(DateTime(date.year, date.month, date.day));
  }

  Future<void> _openTask(TaskModel task) async {
    final outcome = await showTaskDetailSheet(context, task);
    if (outcome != null && mounted) {
      _paginator.release();
      _fetch(page: 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;

    return Scaffold(
      appBar: MainTopBar(
        title: locale.work,
        onBackPressed: () => Navigator.of(context).maybePop(),
      ),
      body: SafeArea(
        top: false,
        child: BlocConsumer<GetTasksBloc, GetTasksState>(
          listenWhen: (prev, next) =>
              prev.loadedCount != next.loadedCount ||
              prev.status != next.status,
          listener: (context, state) {
            if (state.status != Statuses.loading) _paginator.release();
            // Fresh list landed → fade it in once.
            if (state.status == Statuses.success && _fadeOnNextLoad) {
              _fadeOnNextLoad = false;
              _listFadeController.forward(from: 0);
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
                    onPressed: () => _fetch(page: _currentPage + 1),
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            final tasks = state.tasks?.results ?? const <TaskModel>[];
            final groups = groupTasksByDay(tasks);
            final showInitialSpinner = state.isLoading && tasks.isEmpty;
            final showTrailingSpinner =
                state.isLoading && tasks.isNotEmpty && state.hasNext;

            return SlidableAutoCloseBehavior(
              child: CustomScrollView(
              controller: _paginator,
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(top: 24.h, left: 26.w, right: 26.w),
                  sliver: SliverToBoxAdapter(
                    child: CustomCalendar(onDateSelected: _onDatePicked),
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
                SliverPadding(
                  padding: EdgeInsets.only(left: 26.w, right: 26.w, bottom: 8.h),
                  sliver: SliverToBoxAdapter(
                    child: _StatusTabBar(
                      controller: _tabController,
                      onSelected: _onTabSelected,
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
                      onRetry: () => _fetch(page: 1),
                    ),
                  )
                else if (tasks.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: TaskEmptyView(message: 'No tasks here yet.'),
                  )
                else
                  SliverFadeTransition(
                    opacity: _listFade,
                    sliver: SliverMainAxisGroup(
                      slivers: [
                        for (final group in groups)
                          SliverMainAxisGroup(
                            slivers: [
                              SliverPersistentHeader(
                                pinned: true,
                                delegate: _DateHeaderDelegate(
                                  label: dayHeaderLabel(group.day),
                                ),
                              ),
                              SliverPadding(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 26.w),
                                sliver: SliverList.builder(
                                  itemCount: group.tasks.length,
                                  itemBuilder: (_, i) {
                                    final task = group.tasks[i];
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
                            ],
                          ),
                      ],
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
    );
  }
}

/// Underlined status selector (All / Pending / Completed). Drives the bloc's
/// `status` filter via [TaskStatusTab.query].
class _StatusTabBar extends StatelessWidget {
  const _StatusTabBar({required this.controller, required this.onSelected});

  final TabController controller;
  final ValueChanged<TaskStatusTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    // TabBar gives a sliding underline indicator for free; `label` indicator
    // size makes it hug the word width (matching the design) and it animates
    // smoothly between tabs.
    return TabBar(
      controller: controller,
      onTap: (i) => onSelected(TaskStatusTab.values[i]),
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      // Kill the ripple/splash + hover/pressed overlay on tap.
      splashFactory: NoSplash.splashFactory,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      indicatorSize: TabBarIndicatorSize.label,
      indicatorColor: color.textColors.textBrand700,
      indicatorWeight: 2.5,
      dividerColor: Colors.transparent,
      labelColor: color.textColors.textBrand700,
      unselectedLabelColor: color.textColors.textGrey300,
      labelStyle: textStyle.body.sfSBBody17,
      unselectedLabelStyle: textStyle.body.sfSBBody17,
      labelPadding: EdgeInsets.only(right: 28.w),
      tabs: [
        for (final tab in TaskStatusTab.values) Tab(text: tab.label),
      ],
    );
  }
}


class _DateHeaderDelegate extends SliverPersistentHeaderDelegate {
  _DateHeaderDelegate({required this.label});

  final String label;

  static const double _height = 44;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Container(
      height: _height,
      alignment: Alignment.bottomLeft,
      padding: EdgeInsets.only(left: 26.w, right: 26.w, bottom: 12.h),
      child: Text(
        label,
        style: textStyle.body.sfRBody13.copyWith(
          color: color.textColors.textGrey700,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _DateHeaderDelegate oldDelegate) =>
      oldDelegate.label != label;
}
