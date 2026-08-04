import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

class LeisureScreen extends StatefulWidget {
  const LeisureScreen({
    super.key,
    required this.router,
    this.module = const RelaxationDiModule(),
    this.isNewUser = false,
  });
  final LeisureRouter router;
  final RelaxationDiModule module;

  /// При `true` категория открывается на приветственном [LeisureEmptyScreen]
  /// вместо дашборда. Решение принимает враппер по локальному флагу «онбординг
  /// уже видели»; «Skip» отсюда переводит на дашборд на месте, без навигации.
  final bool isNewUser;

  static const double _horizontalPadding = 20;

  @override
  State<LeisureScreen> createState() => _LeisureScreenState();
}

class _LeisureScreenState extends State<LeisureScreen> {
  late bool _showWelcome = widget.isNewUser;

  @override
  Widget build(BuildContext context) {
    final router = widget.router;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final icon = Assets.icons;

    if (_showWelcome) {
      return LeisureEmptyScreen(
        router: router,
        onSkip: () => setState(() => _showWelcome = false),
        // Добавили активность — онбординг больше не нужен: возвращаться
        // пользователь будет уже на дашборд с этой сессией.
        onAddPastActivity: () {
          setState(() => _showWelcome = false);
          router.navigateToRelaxInteraction(context);
        },
      );
    }

    return Updater(
      // Coming back from the relax flow (or any pushed screen) re-fetches the
      // dashboard so a just-created session shows up right away.
      onResume: () => context.read<RelaxationDashboardBloc>().add(
            const FetchRelaxationDashboardEvent(),
          ),
      child: Scaffold(
        backgroundColor: color.bgColors.bgWhite,
        // Mic straight into the relax flow — the same affordance the home
        // screen uses, tinted dark so it reads on this white background.
        floatingActionButton: RoundButton(
          idleColor: color.button.bgDark200,
          onTap: () => router.navigateToRelaxInteraction(context),
          child: icon.icMic01.svg(
            width: 18.w,
            height: 18.h,
            color: color.textColors.textWhite,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        appBar: MainTopBar(
          title: locale.relaxation,
          isNotificationEnabled: true,
          onNotificationTap: () => router.navigateToNotifications(context),
        ),
        body: SafeArea(
          child: BlocBuilder<RelaxationDashboardBloc, RelaxationDashboardState>(
            builder: (context, state) {
              final dashboard = state.dashboard;

              return switch (state.status) {
                Statuses.initial || Statuses.loading => const _DashboardLoading(),
                // Упавшее обновление не должно стирать уже показанные цифры —
                // разворачиваем ошибку только когда показывать нечего.
                Statuses.error when dashboard == null => _DashboardError(
                    failure: state.error,
                    onRetry: () => context.read<RelaxationDashboardBloc>().add(
                          const FetchRelaxationDashboardEvent(),
                        ),
                  ),
                Statuses.error || Statuses.success => dashboard == null
                    ? const _DashboardLoading()
                    : _DashboardContent(dashboard: dashboard, router: router),
              };
            },
          ),
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({
    required this.dashboard,
    required this.router,
  });

  final RelaxationDashboardModel dashboard;
  final LeisureRouter router;

  @override
  Widget build(BuildContext context) {
    final today = dashboard.today;
    final week = dashboard.week;
    final weekGoal = week.goalOf(RelaxationGoalKind.overall);

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 22.h,
        horizontal: LeisureScreen._horizontalPadding.w,
      ),
      child: SingleChildScrollView(
        child: Column(
          spacing: 30.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RelaxedHours(
              hours: today.totalSeconds ~/ 3600,
              minutes: (today.totalSeconds % 3600) ~/ 60,
            ),
            TimesWidget(
              time: TimesModel(
                // Активный отдых считаем продуктивным временем, пассивный
                // и хобби — досугом.
                productiveMinutes: today.minutesOf(RelaxationKind.active),
                leisureMinutes:
                    today.minutesOf(RelaxationKind.passive) + today.minutesOf(RelaxationKind.hobby),
                changeMinutes: today.changeSeconds ~/ 60,
                changePercentage: today.changePercentage,
              ),
            ),
            DailyHealth(
              sessions: dashboard.recentSessions,
              onMore: () => router.navigateToLeisureActivities(context),
            ),
            LifeBalance(byKind: week.byKind),
            WeeklyRelaxedHours(
              bars: _weeklyBars(context),
              totalMinutes: week.totalMinutes.round(),
              achievedHours: weekGoal == null ? null : weekGoal.actualSeconds ~/ 3600,
              goalHours: weekGoal == null ? null : weekGoal.targetMinutes ~/ 60,
              onGoalTap: () => _openGoalSheet(context),
            ),
            // Пока только UI: обработчик Add подключим вместе с флоу
            // создания активности.
            AddTaskCard(
              onAdd: () => router.navigateToRelaxInteraction(context),
            ),
          ],
        ),
      ),
    );
  }

  /// Цели сидируются из dashboard — отдельный `GET /goals/` не нужен.
  Future<void> _openGoalSheet(BuildContext context) async {
    final isChanged = await showRelaxationGoalSheet(
      context,
      dayGoal: dashboard.today.goalOf(RelaxationGoalKind.overall),
      weekGoal: dashboard.week.goalOf(RelaxationGoalKind.overall),
    );
    if (isChanged != true || !context.mounted) return;
    context.read<RelaxationDashboardBloc>().add(const FetchRelaxationDashboardEvent());
  }

  /// Светлая подложка столбика — дневная цель. Её может не быть, тогда за
  /// «полный» столбик берём самый насыщенный день недели.
  List<WeeklyRelaxedBar> _weeklyBars(BuildContext context) {
    final trend = dashboard.week.trend;
    if (trend.isEmpty) return const [];

    final minutes = trend.map((point) => point.totalMinutes.round()).toList();
    final dayGoalMinutes = dashboard.today.goalOf(RelaxationGoalKind.overall)?.targetMinutes;
    final fallbackCapacity = minutes.fold<int>(1, (a, b) => a > b ? a : b);
    final capacity =
        (dayGoalMinutes != null && dayGoalMinutes > 0) ? dayGoalMinutes : fallbackCapacity;

    return [
      for (var i = 0; i < trend.length; i++)
        WeeklyRelaxedBar(
          label: Formatter.eDateFormat.format(trend[i].date),
          minutes: minutes[i],
          capacityMinutes: capacity,
        ),
    ];
  }
}

class _DashboardLoading extends StatelessWidget {
  const _DashboardLoading();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Center(
      child: CircularProgressIndicator(
        color: colors.button.bgSecondary,
        strokeWidth: 2,
      ),
    );
  }
}

class _DashboardError extends StatelessWidget {
  const _DashboardError({
    required this.failure,
    required this.onRetry,
  });

  final Failure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final currentFailure = failure;
    if (currentFailure == null) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: LeisureScreen._horizontalPadding.w,
      ),
      child: FailureView(
        failure: currentFailure,
        onRetry: onRetry,
      ),
    );
  }
}
