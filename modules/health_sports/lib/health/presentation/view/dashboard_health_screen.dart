import 'dart:io';

import 'package:actions/actions.dart';
import 'package:collection/collection.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

/// Идентификаторы источников данных здоровья (значения хранятся в storage
/// как строки и приходят с бэкенда в поле `provider`).
abstract class _HealthSource {
  static const native = 'native';
  static const garmin = 'garmin';
  static const whoop = 'whoop';

  /// Псевдо-источник: пункт меню, открывающий экран подключений.
  static const connections = 'connections';
}

class DashboardHealthScreen extends StatefulWidget {
  const DashboardHealthScreen({
    super.key,
    required this.back,
    this.home,
    this.onNavigateToConnections,
    this.openNotifications,
  });
  final VoidCallback back;
  final VoidCallback? onNavigateToConnections;
  final VoidCallback? home;
  final VoidCallback? openNotifications;

  @override
  State<DashboardHealthScreen> createState() => _DashboardHealthScreenState();
}

class _DashboardHealthScreenState extends State<DashboardHealthScreen> {
  static String? _persistedSource;

  late final _storage = GetIt.instance<HealthSyncSourceStorage>();

  String? _selectedSource;
  final _sourceButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    final storedSource = _storage.getSource();
    // After a log out the health keys are wiped, so a null stored source means
    // a fresh session — drop the stale in-memory pick so we don't surface the
    // previous account's source.
    if (storedSource == null) _persistedSource = null;
    _selectedSource = _persistedSource ?? storedSource;
    _persistedSource ??= storedSource;
    Future.microtask(() {
      if (!mounted) return;
      // Refresh synced devices from the backend so the source picker reflects
      // reality on first entry too — local flags are only a cache populated by
      // the Connections screen.
      context.read<GetHealthProvidersBloc>().add(const SetGetHealthProvidersEvent());
      if (_isExternalSource) {
        _loadHealthStats();
      } else {
        final bloc = context.read<HealthDashboardBloc>();
        bloc.add(const LoadHealthDashboardMetrics());
        // Заодно доливаем закрытые часы на бэкенд. Garmin/Whoop сюда не
        // попадают — их синкает сервер по своему OAuth. Троттлинг внутри,
        // так что частые заходы на экран запросов не порождают.
        bloc.add(const SyncHealthToBackend());
      }
    });
  }

  bool get _isExternalSource =>
      _selectedSource == _HealthSource.garmin || _selectedSource == _HealthSource.whoop;

  void _loadHealthStats() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day).toUtc();
    context.read<GetHealthStatsBloc>().add(SetGetHealthStatsEvent(
          startTime: start,
          endTime: now.toUtc(),
          source: _selectedSource,
        ));
  }

  String get _sourceName {
    switch (_selectedSource) {
      case _HealthSource.whoop:
        return 'Whoop';
      case _HealthSource.garmin:
        return 'Garmin';
      case _HealthSource.native:
      default:
        return Platform.isIOS ? 'Apple Health' : 'Google Fit';
    }
  }

  String? get _sourceLabel {
    switch (_selectedSource) {
      case _HealthSource.whoop:
        return 'W';
      case _HealthSource.garmin:
        return 'GR';
      case _HealthSource.native:
        return Platform.isIOS ? 'A' : 'GF';
      default:
        return null;
    }
  }

  Future<void> _showSourcePicker() async {
    final isGarminSynced = _storage.getGarminSynced();
    final isWhoopSynced = _storage.getWhoopSynced();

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
          value: _HealthSource.native,
          child: Text(
            Platform.isIOS ? 'Apple Health' : 'Google Fit',
            style: menuTextStyle,
          ),
        ),
        if (isWhoopSynced)
          PopupMenuItem<String>(
            value: _HealthSource.whoop,
            child: Text('Whoop', style: menuTextStyle),
          ),
        if (isGarminSynced)
          PopupMenuItem<String>(
            value: _HealthSource.garmin,
            child: Text('Garmin', style: menuTextStyle),
          ),
        PopupMenuItem<String>(
          value: _HealthSource.connections,
          child: Text('Connections', style: menuTextStyle),
        ),
      ],
    );

    if (!mounted) return;

    if (selected == _HealthSource.connections) {
      widget.onNavigateToConnections?.call();
      return;
    }

    if (selected != null) {
      setState(() {
        _selectedSource = selected;
        _persistedSource = selected;
      });
      _storage.saveSource(selected);
      if (selected == _HealthSource.garmin || selected == _HealthSource.whoop) {
        _loadHealthStats();
      } else {
        context.read<HealthDashboardBloc>().add(const LoadHealthDashboardMetrics());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.healthLocale;
    final color = context.themes.colors;

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      appBar: MainTopBar(
        onBackPressed: widget.home,
        title: locale.health,
        isNotificationEnabled: true,
        onNotificationTap: widget.openNotifications,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Шапка с выбором источника не зависит от блоков — держим её вне
            // билдеров, чтобы тики health-данных не перестраивали её.
            _buildSourceHeader(context),
            // Динамическая часть: перестраивается только она при изменении
            // GetHealthStats / HealthDashboard.
            BlocListener<GetHealthProvidersBloc, GetHealthProvidersState>(
              listenWhen: (prev, curr) => prev.providers != curr.providers,
              listener: _onProvidersChanged,
              child: BlocBuilder<GetHealthStatsBloc, GetHealthStatsState>(
                builder: (context, healthStatsState) {
                  return BlocConsumer<HealthDashboardBloc, HealthDashboardState>(
                    listener: (context, state) {
                      if (state.status == Statuses.error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('An unknown error occurred'),
                            backgroundColor: color.textColors.textFireOral,
                          ),
                        );
                      }
                    },
                    builder: (context, state) => _buildMetrics(
                      context,
                      dashboardState: state,
                      healthStatsState: healthStatsState,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onProvidersChanged(BuildContext context, GetHealthProvidersState state) {
    final providers = state.providers;
    if (providers == null) return;

    final garmin = providers.firstWhereOrNull((e) => e.provider == _HealthSource.garmin);
    final whoop = providers.firstWhereOrNull((e) => e.provider == _HealthSource.whoop);

    _storage.saveGarminSynced(garmin?.isSynced ?? false);
    _storage.saveWhoopSynced(whoop?.isSynced ?? false);
    if (garmin?.id != null) _storage.saveGarminId(garmin!.id);
    if (whoop?.id != null) _storage.saveWhoopId(whoop!.id);
    _storage.saveGarminMain(garmin?.isMain ?? false);
    _storage.saveWhoopMain(whoop?.isMain ?? false);
  }

  Widget _buildSourceHeader(BuildContext context) {
    final locale = context.healthLocale;
    final icon = Assets.icons;
    final image = Assets.images;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final sourceLabel = _sourceLabel;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                locale.yourDataFrom,
                style: textStyle.body.oLBody16.copyWith(
                  color: color.textColors.textSoft400,
                ),
              ),
              Text(
                _sourceName,
                style: textStyle.body.oLBody16.copyWith(
                  fontSize: 28.sp,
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
                          image.smartWatch.image(
                            width: 32.w,
                            height: 32.h,
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetrics(
    BuildContext context, {
    required HealthDashboardState dashboardState,
    required GetHealthStatsState healthStatsState,
  }) {
    final isExternal = _isExternalSource;
    final healthStats = healthStatsState.healthStats;

    final metrics = _metricsForState(dashboardState);

    final hasNativeData =
        !isExternal && dashboardState.status == Statuses.success && metrics.hasData;
    final hasExternalData =
        isExternal && healthStatsState.status == Statuses.success && healthStats != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                  isMeters: true,
                )
              : FitActivities(
                  sleep: hasNativeData ? metrics.relaxTime : null,
                  kcal: hasNativeData ? metrics.kcalBurned : null,
                  steps: hasNativeData ? metrics.steps : null,
                  distance: hasNativeData ? metrics.distance : null,
                  bm: hasNativeData ? metrics.bm : null,
                  // metrics.tempo — скорость в м/с, переводим в км/ч.
                  tempo: hasNativeData && metrics.tempo != null
                      ? metrics.tempo! * 3.6
                      : null,
                  tempoUnit: ' km/h',
                ),
        ),
        Stack(
          children: [
            const HealthBg(),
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
                        ? _formatMetric(hasExternalData
                            ? healthStats.avgSystolicMmhg?.toDouble()
                            : null)
                        : _formatMetric(metrics.bloodPressureSystolic),
                    bloodPressureDiastolic: isExternal
                        ? _formatMetric(hasExternalData
                            ? healthStats.avgDiastolicMmhg?.toDouble()
                            : null)
                        : _formatMetric(metrics.bloodPressureDiastolic),
                  ),
                  if (isExternal)
                    EnergyIndicator(
                      value: hasExternalData
                          ? (healthStats.avgBodyBatteryPct ?? 0).toDouble()
                          : 0.0,
                    ),
                  DailyActivity(
                    hours: isExternal
                        ? _formatDuration(Duration(
                            seconds: hasExternalData ? healthStats.totalSeconds : 0))
                        : _formatDuration(metrics.totalActiveDuration),
                    kcal: isExternal
                        ? _formatMetric(hasExternalData ? healthStats.totalKcal : null)
                        : _formatMetric(metrics.kcalBurned),
                  ),
                  ActivitiesType(
                    nativeActivities: isExternal ? null : metrics.activities,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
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

  HealthDashboardMetrics _metricsForState(HealthDashboardState state) {
    if (state.status == Statuses.success && state.metrics != null) {
      return state.metrics!;
    }

    return HealthDashboardMetrics.empty(sourceName: '');
  }
}
