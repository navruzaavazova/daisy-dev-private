import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthRecordsStats extends StatefulWidget {
  const HealthRecordsStats({super.key});

  @override
  State<HealthRecordsStats> createState() => _HealthRecordsStatsState();
}

class _HealthRecordsStatsState extends State<HealthRecordsStats> {
  @override
  void initState() {
    super.initState();
    context.read<GetHealthStatsBloc>().add(
          SetGetHealthStatsEvent(
            startTime: DateTime.now().toUtc().subtract(
                  Duration(
                    hours: -5,
                  ),
                ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return BlocBuilder<GetHealthStatsBloc, GetHealthStatsState>(
      builder: (context, state) {
        final healthStats = state.healthStats;
        return Column(
          spacing: 6.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ActivityTimeContainer(
              firstText: "${healthStats?.avgAvgBpm ?? 0}",
              secondText: 'B/M',
              icon: asset.heartIcon.svg(
                width: 10.w,
                height: 9.h,
              ),
            ),
            ActivityTimeContainer(
              firstText: "${healthStats?.totalSteps ?? 0}",
              secondText: 'STEPS',
              icon: asset.walkIcon.svg(
                width: 10.w,
                height: 9.h,
              ),
            ),
            ActivityTimeContainer(
              firstText: "${healthStats?.totalKcal ?? 0}",
              secondText: 'KCAL',
              icon: asset.kcalIcon.svg(
                width: 10.w,
                height: 9.h,
              ),
            ),
            ActivityTimeContainer(
              firstText:
                  formatDuration(healthStats?.totalSeconds ?? 0, short: true),
              secondText: '',
              icon: asset.restIcon.svg(
                color: color.button.bgSecondary,
                width: 10.w,
                height: 9.h,
              ),
            ),
          ],
        );
      },
    );
  }
}
