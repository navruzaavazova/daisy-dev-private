//import 'package:common_base/common_base.dart';
import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
//import 'package:health_sports/health_sports.dart';

class DashboardHealthScreen extends StatefulWidget {
  const DashboardHealthScreen({super.key, required this.back});
  final VoidCallback back;

  @override
  State<DashboardHealthScreen> createState() => _DashboardHealthScreenState();
}

class _DashboardHealthScreenState extends State<DashboardHealthScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () {
        if (!mounted) return;
        context.read<HealthDashboardBloc>().add(const LoadHealthDashboardMetrics());
        context.read<BalanceStatsBloc>().add(const SetBalanceStatsEvent(period: 'week'));
      },
    );
  }

  // Future<void> healthInit() async {
  //   context.read<AppleHealthBloc>().add(const InitializeAppleHealth());
  //   context.read<GoogleFitBloc>().add(const InitializeGoogleFit());
  // }
  @override
  Widget build(BuildContext context) {
    final locale = context.healthLocale;
    final icon = Assets.icons;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return BlocConsumer<HealthDashboardBloc, HealthDashboardState>(
      listener: (context, state) {
        if (state.status == Statuses.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.status.isError ? 'An unknown error occurred' : ''),
              backgroundColor: color.textColors.textFireOral,
            ),
          );
        }
        if (state.status == Statuses.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Health data loaded successfully'),
              backgroundColor: color.button.bgPrimary,
            ),
          );
        }
        if (state.status == Statuses.loading) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Loading health data...'),
              backgroundColor: color.button.bgPrimary,
            ),
          );
        }
      },
      builder: (context, state) {
        final metrics = _metricsForState(state);
        final totalActivityTime =
            metrics.walkingTime + metrics.runTime + metrics.relaxTime + metrics.workoutTime;
        final hasHealthData = state.status == Statuses.success && metrics.hasData;

        return Scaffold(
          backgroundColor: color.bgColors.bgWhite,
          appBar: MainTopBar(
            onBackPressed: widget.back,
            title: locale.health,
            icon: Padding(
              padding: EdgeInsets.all(17),
              child: icon.workNotificationRed.svg(
                width: 18.w,
                height: 18.h,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            locale.overallBodyPerformance,
                            style: textStyle.body.oLBody16.copyWith(
                              color: color.textColors.textSoft400,
                            ),
                          ),
                          BlocBuilder<BalanceStatsBloc, BalanceStatsState>(
                            builder: (context, balanceState) {
                              final health = balanceState.balanceStats?.data.firstWhere(
                                (e) => e.categorySlug == 'health',
                                orElse: () => const BalanceStatsResponseModel(
                                  categoryId: 2,
                                  categoryName: 'Health',
                                  categorySlug: 'health',
                                  plannedHours: 0,
                                  actualHours: 0,
                                  plannedDuration: '',
                                  actualDuration: '',
                                  difference: 0,
                                  percentage: 0,
                                  balanceStatus: 'balanced',
                                  subcategories: [],
                                  period: '',
                                  startDate: '',
                                  endDate: '',
                                ),
                              );
                              final percentage = health?.percentage.toStringAsFixed(0) ?? '0';
                              return Text(
                                "$percentage% ${locale.fit}",
                                style: textStyle.body.oLBody16.copyWith(
                                  fontSize: 36.sp,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          // Handle tap event
                        },
                        child: CommonContainer(
                          borderRadius: 100.r,
                          width: 91.w,
                          height: 52.h,
                          borderColor: color.colorTransparent.transparent,
                          bgColor: color.bgColors.bgBlack.withValues(
                            alpha: 0.05,
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: 13.w,
                              top: 10.h,
                              bottom: 10.h,
                              left:24.w
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  height: 24.h,
                                  width: 13.w,
                                  child: icon.icPlusNew.svg(
                                    width: 13.w,
                                    height: 24.h,
                                  ),
                                ),
                                icon.icHealthSmartWatch.svg(
                                  width: 32.w,
                                  height: 32.h,
                                  color: color.bgColors.bgBlack,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // if (state.status == Statuses.loading)
                //   Padding(
                //     padding: EdgeInsets.symmetric(horizontal: 18.w),
                //     child: LinearProgressIndicator(
                //       color: color.button.brandMain,
                //       backgroundColor: color.button.bgSub,
                //     ),
                //   ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 18.w,
                    right: 18.w,
                    bottom: 28.h,
                  ),
                  child: FitActivities(
                    sleep: hasHealthData ? metrics.relaxTime : null,
                    kcal: hasHealthData ? metrics.kcalBurned : null,
                    steps: hasHealthData ? metrics.steps : null,
                    distance: hasHealthData ? metrics.distance : null,
                    bm: hasHealthData ? metrics.bm : null,
                    tempo: hasHealthData ? metrics.tempo : null,
                  ),
                ),
                Stack(
                  children: [
                    HealthBg(),
                    Padding(
                      padding: EdgeInsets.only(
                        top: 48.0.h,
                        left: 18.0.w,
                        right: 18.0.w,
                        bottom: 30.h,
                      ),
                      child: Column(
                        spacing: 19.h,
                        children: [
                          HeartBlood(
                            heartRate: _formatMetric(metrics.heartRate),
                            bloodPressureSystolic: _formatMetric(
                              metrics.bloodPressureSystolic,
                            ),
                            bloodPressureDiastolic: _formatMetric(
                              metrics.bloodPressureDiastolic,
                            ),
                          ),
                          EnergyIndicator(
                            value: _energyPercent(metrics.kcalBurned),
                          ),
                          DailyActivity(
                            hours: _formatDuration(totalActivityTime),
                            kcal: _formatMetric(metrics.kcalBurned),
                          ),
                          // TodayStatistics(
                          //   title: locale.todayActivity,
                          //   items: todayStatisticsItems,
                          //   onTapAdd: () {},
                          //   onTapCalendar: () {},
                          //   onSelected: (index) {},
                          // ),
                          ActivitiesType(
                            runningTime: _formatDuration(metrics.runTime),
                            runningValue: _formatMetric(metrics.steps),
                            runningUnit: locale.steps.toLowerCase(),
                            workOutTime: _formatDuration(
                              metrics.workoutTime,
                            ),
                            workOutValue: _formatMetric(metrics.steps),
                            workOutUnit: locale.steps.toLowerCase(),
                            relaxValue: _formatDuration(
                              metrics.relaxTime,
                            ),
                            relaxUnit: "",
                            kcalValue: _formatMetric(metrics.kcalBurned),
                            deviceName: metrics.sourceName,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatMetric(double? value) {
    if (value == null || value <= 0) return '0';
    if (value % 1 == 0) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }

  String _formatDuration(Duration duration) {
    if (duration <= Duration.zero) return '0m';
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0 && minutes > 0) return '${hours}h ${minutes}m';
    if (hours > 0) return '${hours}h';
    return '${minutes}m';
  }

  double _energyPercent(double kcalBurned) {
    const dailyKcalGoal = 1000.0;
    return ((kcalBurned / dailyKcalGoal) * 100).clamp(0, 100).toDouble();
  }

  HealthDashboardMetrics _metricsForState(HealthDashboardState state) {
    if (state.status == Statuses.success && state.metrics != null) {
      return state.metrics!;
    }

    return HealthDashboardMetrics.empty(sourceName: '');
  }
}
