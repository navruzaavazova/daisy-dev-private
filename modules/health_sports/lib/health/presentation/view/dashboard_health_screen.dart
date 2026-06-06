import 'dart:io';

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class DashboardHealthScreen extends StatefulWidget {
  const DashboardHealthScreen({
    super.key,
    required this.back,
    this.onNavigateToConnections,
  });
  final VoidCallback back;
  final VoidCallback? onNavigateToConnections;

  @override
  State<DashboardHealthScreen> createState() => _DashboardHealthScreenState();
}

class _DashboardHealthScreenState extends State<DashboardHealthScreen> {
  static String? _persistedSource;

  String? _selectedSource;
  final _sourceButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    final storedSource = GetIt.instance<HealthSyncSourceStorage>().getSource();
    _selectedSource = _persistedSource ?? storedSource;
    _persistedSource ??= storedSource;
    Future.microtask(() {
      if (!mounted) return;
      if (_isExternalSource) {
        _loadHealthStats();
      } else {
        context.read<HealthDashboardBloc>().add(const LoadHealthDashboardMetrics());
      }
    });
  }

  bool get _isExternalSource =>
      _selectedSource == 'garmin' || _selectedSource == 'whoop';

  void _loadHealthStats() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day).toUtc();
    context.read<GetHealthStatsBloc>().add(SetGetHealthStatsEvent(
      startTime: start,
      endTime: now.toUtc(),
      source: _selectedSource,
    ));
  }

  String? get _sourceLabel {
    switch (_selectedSource) {
      case 'whoop':
        return 'W';
      case 'garmin':
        return 'GR';
      case 'native':
        return Platform.isIOS ? 'A' : 'GF';
      default:
        return null;
    }
  }

  Future<void> _showSourcePicker() async {
    final storage = GetIt.instance<HealthSyncSourceStorage>();
    final isGarminSynced = storage.getGarminSynced();
    final isWhoopSynced = storage.getWhoopSynced();

    final renderBox = _sourceButtonKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null || !mounted) return;

    final position = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;
    final screenWidth = MediaQuery.of(context).size.width;
    final menuTextStyle = context.themes.textStyles.body.sfMBody14;
    final menuBgColor = context.themes.colors.bgColors.bgWhite;

    final selected = await showMenu<String>(
      context: context,
      color: menuBgColor,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      position: RelativeRect.fromLTRB(
        position.dx,
        position.dy + size.height + 4,
        screenWidth - position.dx - size.width,
        0,
      ),
      items: [
        PopupMenuItem<String>(
          value: 'native',
          child: Text(
            Platform.isIOS ? 'Apple Health' : 'Google Fit',
            style: menuTextStyle,
          ),
        ),
        if (isWhoopSynced)
          PopupMenuItem<String>(
            value: 'whoop',
            child: Text('Whoop', style: menuTextStyle),
          ),
        if (isGarminSynced)
          PopupMenuItem<String>(
            value: 'garmin',
            child: Text('Garmin', style: menuTextStyle),
          ),
        PopupMenuItem<String>(
          value: 'connections',
          child: Text('Connections', style: menuTextStyle),
        ),
      ],
    );

    if (!mounted) return;

    if (selected == 'connections') {
      widget.onNavigateToConnections?.call();
      return;
    }

    if (selected != null) {
      setState(() {
        _selectedSource = selected;
        _persistedSource = selected;
      });
      GetIt.instance<HealthSyncSourceStorage>().saveSource(selected);
      if (selected == 'garmin' || selected == 'whoop') {
        _loadHealthStats();
        final storage = GetIt.instance<HealthSyncSourceStorage>();
        final id = selected == 'garmin' ? storage.getGarminId() : storage.getWhoopId();
        if (id != null) {
          try {
            context.read<GetHealthProvidersBloc>().add(
              PatchHealthProviderEvent(id: id, isMain: true, provider: selected),
            );
          } catch (_) {}
        }
      } else {
        context.read<HealthDashboardBloc>().add(const LoadHealthDashboardMetrics());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.healthLocale;
    final icon = Assets.icons;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return BlocListener<GetHealthProvidersBloc, GetHealthProvidersState>(
      listenWhen: (prev, curr) =>
          prev.patchStatus != curr.patchStatus && curr.patchStatus == Statuses.success,
      listener: (context, state) {
        final storage = GetIt.instance<HealthSyncSourceStorage>();
        if (state.patchedProvider == 'garmin') {
          storage.saveGarminMain(true);
          storage.saveWhoopMain(false);
        } else if (state.patchedProvider == 'whoop') {
          storage.saveWhoopMain(true);
          storage.saveGarminMain(false);
        }
      },
      child: BlocBuilder<GetHealthStatsBloc, GetHealthStatsState>(
        builder: (context, healthStatsState) {
          final healthStats = healthStatsState.healthStats;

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
          },
          builder: (context, state) {
            final isExternal = _isExternalSource;

            final metrics = _metricsForState(state);
            final totalActivityTime =
                metrics.walkingTime + metrics.runTime + metrics.relaxTime + metrics.workoutTime;

            final hasNativeData = !isExternal && state.status == Statuses.success && metrics.hasData;
            final hasExternalData = isExternal &&
                healthStatsState.status == Statuses.success &&
                healthStats != null;

            final sourceLabel = _sourceLabel;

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
                      padding: EdgeInsets.symmetric(horizontal: 18.w),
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
                              Text(
                                "0% ${locale.fit}",
                                style: textStyle.body.oLBody16.copyWith(
                                  fontSize: 36.sp,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            key: _sourceButtonKey,
                            onTap: _showSourcePicker,
                            child: CommonContainer(
                              borderRadius: 100.r,
                              width: 91.w,
                              height: 52.h,
                              borderColor: color.colorTransparent.transparent,
                              bgColor: color.bgColors.bgBlack.withValues(alpha: 0.05),
                              child: sourceLabel != null
                                  ? Center(
                                      child: Text(
                                        sourceLabel,
                                        style: textStyle.body.oLBody16.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: color.bgColors.bgBlack,
                                        ),
                                      ),
                                    )
                                  : Padding(
                                      padding: EdgeInsets.only(
                                          right: 13.w, top: 10.h, bottom: 10.h, left: 24.w),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            height: 24.h,
                                            width: 13.w,
                                            child: icon.icPlusNew.svg(width: 13.w, height: 24.h),
                                          ),
                                          icon.icHealthSmartWatch.svg(
                                            width: 32.w,
                                            height: 32.h,
                                            colorFilter: ColorFilter.mode(
                                              color.bgColors.bgBlack,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 18.w, right: 18.w, bottom: 28.h),
                      child: isExternal
                          ? FitActivities(
                              sleep: hasExternalData
                                  ? Duration(seconds: healthStats.totalSleepSeconds ?? 0)
                                  : null,
                              kcal: hasExternalData ? healthStats.totalKcal : null,
                              steps: hasExternalData ? healthStats.totalSteps : null,
                              distance: hasExternalData ? healthStats.totalMeters : null,
                              bm: hasExternalData ? healthStats.avgRestingBpm?.toDouble() : null,
                              tempo: hasExternalData ? healthStats.avgStrain : null,
                            )
                          : FitActivities(
                              sleep: hasNativeData ? metrics.relaxTime : null,
                              kcal: hasNativeData ? metrics.kcalBurned : null,
                              steps: hasNativeData ? metrics.steps : null,
                              distance: hasNativeData ? metrics.distance : null,
                              bm: hasNativeData ? metrics.bm : null,
                              tempo: hasNativeData ? metrics.tempo : null,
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
                                heartRate: isExternal
                                    ? _formatMetric(hasExternalData ? healthStats.avgAvgBpm : null)
                                    : _formatMetric(metrics.heartRate),
                                bloodPressureSystolic: isExternal
                                    ? _formatMetric(hasExternalData ? healthStats.avgSystolicMmhg?.toDouble() : null)
                                    : _formatMetric(metrics.bloodPressureSystolic),
                                bloodPressureDiastolic: isExternal
                                    ? _formatMetric(hasExternalData ? healthStats.avgDiastolicMmhg?.toDouble() : null)
                                    : _formatMetric(metrics.bloodPressureDiastolic),
                              ),
                              EnergyIndicator(
                                value: isExternal
                                    ? (hasExternalData ? (healthStats.avgBodyBatteryPct ?? 0) / 100.0 : 0.0)
                                    : _energyPercent(metrics.kcalBurned),
                              ),
                              DailyActivity(
                                hours: isExternal
                                    ? _formatDuration(Duration(seconds: hasExternalData ? healthStats.totalSeconds : 0))
                                    : _formatDuration(totalActivityTime),
                                kcal: isExternal
                                    ? _formatMetric(hasExternalData ? healthStats.totalKcal : null)
                                    : _formatMetric(metrics.kcalBurned),
                              ),
                              ActivitiesType(
                                runningTime: isExternal ? '0m' : _formatDuration(metrics.runTime),
                                runningValue: isExternal ? '0' : _formatMetric(metrics.steps),
                                runningUnit: locale.steps.toLowerCase(),
                                workOutTime: isExternal ? '0m' : _formatDuration(metrics.workoutTime),
                                workOutValue: isExternal ? '0' : _formatMetric(metrics.steps),
                                workOutUnit: locale.steps.toLowerCase(),
                                relaxValue: isExternal ? '0m' : _formatDuration(metrics.relaxTime),
                                relaxUnit: "",
                                kcalValue: isExternal
                                    ? _formatMetric(hasExternalData ? healthStats.totalKcal : null)
                                    : _formatMetric(metrics.kcalBurned),
                                deviceName: isExternal ? (_selectedSource ?? '') : metrics.sourceName,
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
      },
      ),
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
