import 'dart:ui';
import 'package:account/account.dart';
import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/data_source/dashboard_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/dashboard_repository_impl.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:main/main.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';
// Узкий импорт: полный barrel subscription экспортирует extension `appLocale`,
// который конфликтует с одноимённым из account.
import 'package:subscription/revenue_cat/revenue_cat.dart';

const _hiddenMeetupStatuses = {'completed', 'deleted', 'cancelled'};

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.router, required this.skipVerify});
  final HomeRouter router;
  final bool skipVerify;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _workDone = 0;
  int _workPending = 0;
  int _workTotal = 0;

  double get _workDonePercent => _workTotal > 0 ? (_workDone / _workTotal) * 100 : 0;

  double _familyPercent = 0;
  double _familyTarget = 0;

  int _familyMeetups = 0;

  // Finance savings progress, derived client-side from the user's goals — the
  // backend category-stats feed is task-shaped (completed/total) and carries no
  // finance entry, so the tile would otherwise always read 0%.
  double _financePercent = 0;
  int _financeGoalCount = 0;
  double _financeLeft = 0;

  // Relax progress against the weekly `overall` goal. Как и у финансов,
  // category-stats тут не годится: он считает завершённые активности, а отдых
  // живёт в своём `/relaxation/dashboard/` и меряется временем, а не штуками.
  // `_relaxGoalMinutes == 0` — цели нет, плитка остаётся на Start.
  double _relaxPercent = 0;
  int _relaxGoalMinutes = 0;
  int _relaxLeftMinutes = 0;

  @override
  void initState() {
    super.initState();
    // verify сессии теперь делается на splash до входа сюда; здесь только
    // инициализация при заходе на Home.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadProfile();
      _loadCategoryStats();
      _loadWorkTaskStats();
      _loadFamilyDashboard();
      _loadFamilyMeetups();
      _loadFinanceProgress();
      _loadRelaxProgress();
      _loadHomeSummary();
      _initPushAndAppleSync();
    });
  }

  void _loadHomeSummary({bool force = false}) {
    // The name only tunes the model's tone — the greeting itself renders the
    // name from the profile bloc, so an unresolved profile is harmless here.
    final firstName = context.read<GetProfileInfoBloc>().state.profile?.firstName;
    context.read<HomeSummaryBloc>().add(LoadHomeSummary(firstName: firstName, force: force));
  }

  /// Pull-to-refresh. `force` lets the user ask for freshly worded copy even
  /// when nothing changed; the spinner tracks the awaitable loads.
  Future<void> _onPullToRefresh() async {
    _loadProfile();
    _loadCategoryStats();
    _loadHomeSummary(force: true);

    await Future.wait([
      _loadWorkTaskStats(),
      _loadFamilyDashboard(),
      _loadFamilyMeetups(),
      _loadFinanceProgress(),
      _loadRelaxProgress(),
    ]);
  }

  Future<void> _initPushAndAppleSync() async {
    final pushService = GetIt.instance<PushNotificationService>();
    await pushService.init();
    if (!mounted) return;
    final syncService = AppleSyncService(
      eventsBloc: context.read<GetEventsListBloc>(),
      appleBloc: context.read<GetAppleEventsBloc>(),
      createBloc: context.read<CreateEventBloc>(),
    );
    syncService.syncAppleEvents();
  }

  ({DateTime start, DateTime end}) get _thisWeek {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: now.weekday - 1));
    final sunday = DateTime(monday.year, monday.month, monday.day + 6, 23, 59, 59);
    return (start: monday, end: sunday);
  }

  void _loadCategoryStats() {
    final week = _thisWeek;
    context.read<CategoryStatsBloc>().add(SetCategoryStatsEvent(startTime: week.start, endTime: week.end));
  }

  void _loadProfile() {
    context.read<GetProfileInfoBloc>().add(SetGetProfileInfoEvent());
  }

  void _refreshOnReturn() {
    _loadProfile();
    _loadCategoryStats();
    _loadWorkTaskStats();
    _loadFamilyDashboard();
    _loadFamilyMeetups();
    _loadFinanceProgress();
    _loadRelaxProgress();
    // Returning from a create/edit flow is the most common way the summary goes
    // stale. Stage 2 adds the CRUD-driven signal; this covers the common path.
    _loadHomeSummary();
  }

  Future<void> _loadFamilyDashboard() async {
    final week = _thisWeek;
    final useCase = GetDashboardUseCase(
      repository: DashboardRepositoryImpl(
        remoteDataSource: DashboardRemoteDataSource(
          apiService: GetIt.I<ApiService>(),
        ),
      ),
    );
    final result = await useCase(
      DashboardParams(startTime: week.start, endTime: week.end),
    );
    if (!mounted) return;
    result.fold(
      onFailure: (_) {},
      onSuccess: (data) {
        var target = 0.0;
        var actual = 0.0;
        for (final d in data.activity) {
          target += d.target;
          actual += d.actual;
        }
        setState(() {
          _familyTarget = target;
          _familyPercent = target > 0 ? ((actual / target) * 100).clamp(0, 100).toDouble() : 0;
        });
      },
    );
  }

  Future<void> _loadFinanceProgress() async {
    try {
      final res = await GetIt.I<ApiService>().get<Map<String, dynamic>>(
        Endpoints.financeGoals,
        params: const {'is_active': true, 'page': 1, 'page_size': 50},
        parser: ObjectParser<Map<String, dynamic>>((json) => json),
      );
      final data = res['data'] as Map<String, dynamic>? ?? const {};
      final results = (data['results'] as List?) ?? const [];
      var saved = 0.0;
      var target = 0.0;
      for (final r in results.whereType<Map<String, dynamic>>()) {
        saved += _toDouble(r['current_amount']);
        target += _toDouble(r['target_amount']);
      }
      if (!mounted) return;
      setState(() {
        _financeGoalCount = results.length;
        _financePercent = target > 0 ? ((saved / target) * 100).clamp(0, 100).toDouble() : 0;
        _financeLeft = (target - saved).clamp(0, double.infinity).toDouble();
      });
    } catch (_) {
      // Leave the tile at its last-known values on a fetch miss.
    }
  }

  Future<void> _loadRelaxProgress() async {
    // Стек собирается инлайном, как у семейного дашборда: RelaxationDiModule
    // регистрирует без guard'а и конфликтовал бы со скоупом экрана Relaxation.
    final useCase = GetRelaxationDashboardUseCase(
      repository: RelaxationRepositoryImpl(
        remoteDataSource: RelaxationRemoteDataSource(
          apiService: GetIt.I<ApiService>(),
        ),
      ),
    );
    final result = await useCase(RelaxationDashboardQueryModel());
    if (!mounted) return;
    result.fold(
      onFailure: (_) {},
      onSuccess: (dashboard) {
        final goal = dashboard.week.goalOf(RelaxationGoalKind.overall);
        setState(() {
          if (goal == null) {
            _relaxGoalMinutes = 0;
            _relaxPercent = 0;
            _relaxLeftMinutes = 0;
            return;
          }
          _relaxGoalMinutes = goal.targetMinutes;
          // Бэк не ограничивает прогресс сотней — индикатору выше 100 нечего
          // рисовать.
          _relaxPercent = goal.progressPercentage.clamp(0, 100).toDouble();
          _relaxLeftMinutes = (goal.targetMinutes - goal.actualMinutes).clamp(0, goal.targetMinutes);
        });
      },
    );
  }

  static double _toDouble(Object? v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0;
  }

  Future<void> _loadFamilyMeetups() async {
    final result = await GetIt.I<GetEventsListUseCase>()(
      EventQueryUseCaseParams(
        category: '3',
        ordering: '-start_time',
        pageSize: 50,
        page: 1,
      ),
    );
    if (!mounted) return;
    result.fold(
      onFailure: (_) {},
      onSuccess: (data) {
        final now = DateTime.now();
        final count = data.results.where((e) {
          final start = e.startTime;
          if (start == null || start.isBefore(now)) return false;
          return !_hiddenMeetupStatuses.contains(e.status?.toLowerCase());
        }).length;
        setState(() => _familyMeetups = count);
      },
    );
  }

  Future<void> _loadWorkTaskStats() async {
    final week = _thisWeek;
    final result = await GetIt.I<TaskStatsUseCase>()(
      StatsQueryUseCaseParams(startTime: week.start, endTime: week.end),
    );
    if (!mounted) return;
    result.fold(
      onFailure: (_) {},
      onSuccess: (stats) {
        var done = 0;
        var pending = 0;
        var total = 0;
        for (final s in stats ?? const <TaskStatsModel>[]) {
          done += s.completed;
          pending += s.notCompleted;
          total += s.total;
        }
        setState(() {
          _workDone = done;
          _workPending = pending;
          _workTotal = total;
        });
      },
    );
  }

  CategoryStatsResponseModel? _statFor(
    List<CategoryStatsResponseModel> stats,
    List<String> keywords,
  ) {
    for (final s in stats) {
      final name = s.categoryName.toLowerCase();
      if (keywords.any(name.contains)) return s;
    }
    return null;
  }

  /// «7 hr 30 min» / «45 min» / «2 hr» — как в блоке Weekly Relaxed hours.
  String _durationText(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return '$m min';
    if (m == 0) return '$h hr';
    return '$h hr $m min';
  }

  String _relaxSubtitle() {
    final locale = context.mainLocale;
    if (_relaxGoalMinutes <= 0) return locale.setWeeklyGoal;
    if (_relaxLeftMinutes <= 0) return locale.weeklyGoalReached;
    return locale.leftToYourGoal(_durationText(_relaxLeftMinutes));
  }

  String _pendingText(int n) => '$n Pending ${n == 1 ? 'Task' : 'Tasks'}';

  String _meetupsText(int n) => '$n Upcoming ${n == 1 ? 'Meetup' : 'Meetups'}';

  String _pendingLabel(CategoryStatsResponseModel? stat) => _pendingText(stat?.notCompleted ?? 0);

  double _percentFor(CategoryStatsResponseModel? stat) {
    final total = stat?.total ?? 0;
    if (total <= 0) return 0;
    return (stat!.completed / total) * 100;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final image = Assets.images;
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final now = DateTime.now();

    final profile = context.watch<GetProfileInfoBloc>().state.profile;
    final profilePhoto = profile?.profilePicture ?? '';

    // The header greeting is the entry point to the AI summary page. Prefer the
    // model's warm greeting once it's caught up to the current snapshot;
    // otherwise the deterministic time-of-day greeting.
    final summaryState = context.watch<HomeSummaryBloc>().state;
    final aiResult = summaryState.result;
    final aiSnapshot = summaryState.snapshot;
    final aiGreetingCurrent = aiResult != null &&
        aiSnapshot != null &&
        aiResult.matches(aiSnapshot.contentHash, timeBucketOf(now));
    final greeting = greetingLead(
      aiGreetingCurrent ? aiResult.greeting : greetingFor(now),
      now,
    );

    final categoryStats =
        context.watch<CategoryStatsBloc>().state.categoryStats ?? const <CategoryStatsResponseModel>[];
    final healthStat = _statFor(categoryStats, ['health', 'sport']);

    Widget trailing(int total, double percent, VoidCallback onTap) => total > 0
        ? PercentRow(
            icon: icon.dashPolygon,
            percent: '${percent.round()}',
          )
        : StartButton(onPressed: onTap, text: locale.start);

    return Updater(
      onResume: _refreshOnReturn,
      child: Scaffold(
        backgroundColor: color.bgColors.bgWeak50,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      spacing: 8.w,
                      children: [
                        CustomAvatar(
                          size: 40.h,
                          onTap: () => widget.router.navigateToAccount(context),
                          imageUrl: profilePhoto,
                        ),
                        const ProBadge(),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        showDialog(
                          fullscreenDialog: true,
                          barrierColor: Colors.black.withValues(alpha: 0.6),
                          context: context,
                          builder: (context) => AIQuicker(
                            goBack: () => widget.router.back(context),
                            goVoice: () => widget.router.navigateToAssistant(context),
                            goHealth: () => widget.router.navigateToHealth(
                              context: context,
                              isNewUser: false,
                            ),
                            goFinance: () => widget.router.navigateToFinance(context),
                            goCategory: (category) => widget.router.navigateToInteractionCategory(
                              context,
                              category,
                            ),
                          ),
                        );
                      },
                      icon: icon.dashMenu.svg(width: 24, height: 24),
                    ),
                  ],
                ),
                Expanded(
                  child: Stack(
                    children: [
                      PetalRefreshIndicator(
                        onRefresh: _onPullToRefresh,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Day of week + the date stacked compactly beside
                              // it (day/month over year).
                              Text(
                                DashboardFormatter.formatDayOfWeek(now),
                                style: textStyle.heading.cDMHead64.copyWith(
                                  color: color.textColors.textBrand900,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    DashboardFormatter.formatDayMonth(now),
                                    style: textStyle.body.sfRBody16.copyWith(
                                      color: color.textColors.textBrand900,
                                    ),
                                  ),
                                  Text(
                                    DashboardFormatter.formatYear(now),
                                    style: textStyle.body.sfRBody16.copyWith(
                                      color: color.textColors.textBrand900,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 12.w),
                              // The AI day-summary moved to its own page; the
                              // greeting is now the tappable entry point to it.
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => widget.router
                                      .navigateToAiSummary(context),
                                  // Bold, underlined greeting — the tap target
                                  // for the AI summary page. FittedBox keeps it
                                  // on one line, scaling down only if needed.
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      greeting,
                                      maxLines: 1,
                                      style: textStyle.heading.cDSBHead30
                                          .copyWith(
                                        color: color.textColors.textBlack,
                                        decoration: TextDecoration.underline,
                                        decorationColor:
                                            color.textColors.textBlack,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 30.h),
                          DashboardIndicatorButton(
                            onPressed: () => widget.router.navigateToWork(context),
                            percent: _workDonePercent,
                            color: color.button.orangeDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.work,
                            subtitle: _pendingText(_workPending),
                            icon: image.work.image(width: 36.w, height: 36.h),
                            child: trailing(
                              _workTotal,
                              _workDonePercent,
                              () => widget.router.navigateToWork(context),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () => widget.router.navigateToHealth(
                              context: context,
                              isNewUser: false,
                            ),
                            percent: _percentFor(healthStat),
                            color: color.button.redDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.health,
                            subtitle: _pendingLabel(healthStat),
                            icon: image.heart.image(width: 36.w, height: 36.h),
                            child: trailing(
                              healthStat?.total ?? 0,
                              _percentFor(healthStat),
                              () => widget.router.navigateToHealth(
                                context: context,
                                isNewUser: true,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          DashboardIndicatorButton(
                            onPressed: () => widget.router.navigateToFamily(context),
                            percent: _familyPercent,
                            color: color.button.greenDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.family,
                            subtitle: _meetupsText(_familyMeetups),
                            icon: image.family.image(width: 36.w, height: 36.h),
                            child: trailing(
                              _familyTarget.round(),
                              _familyPercent,
                              () => widget.router.navigateToFamily(context),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () => widget.router.navigateToFinance(context),
                            percent: _financePercent,
                            color: color.button.purpleDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.finance,
                            subtitle: _financeGoalCount > 0
                                ? '\$${_financeLeft.round()} left to your goals'
                                : 'Set your first goal',
                            icon: image.finance.image(width: 36.w, height: 36.h),
                            child: trailing(
                              _financeGoalCount,
                              _financePercent,
                              () => widget.router.navigateToFinance(
                                context,
                                isNewUser: true,
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () => widget.router.navigateToLeisure(context),
                            percent: _relaxPercent,
                            color: color.button.blueDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.relax,
                            subtitle: _relaxSubtitle(),
                            icon: image.relax.image(width: 36.w, height: 36.h),
                            // Без недельной цели прогресс не от чего считать —
                            // плитка остаётся на Start, как финансовая.
                            child: trailing(
                              _relaxGoalMinutes,
                              _relaxPercent,
                              () => widget.router.navigateToLeisure(context),
                            ),
                          ),
                          SizedBox(height: 40.h),
                        ],
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: IgnorePointer(
                          child: ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                              child: Container(
                                height: 70.h,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.white.withValues(alpha: 0.0),
                                      Colors.white.withValues(alpha: 0.75),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: RoundButton(
          onTap: () => widget.router.navigateToInteraction(context),
          child: icon.icMic01.svg(
            width: 18.w,
            height: 18.h,
            color: color.button.brandMain,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      ),
    );
  }
}
