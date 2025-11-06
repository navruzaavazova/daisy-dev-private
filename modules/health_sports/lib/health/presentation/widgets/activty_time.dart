import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class ActivtyTime extends StatefulWidget {
  const ActivtyTime({super.key});

  @override
  State<ActivtyTime> createState() => _ActivtyTimeState();
}

class _ActivtyTimeState extends State<ActivtyTime> {
  @override
  void initState() {
    super.initState();
    context.read<GetSubCategoryStatsBloc>().add(SetGetSubCategoryStatsEvent(
        startTime: DateTime.now().toUtc(),
        endTime: DateTime.now().toUtc(),
        categoryId: 2));
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return BlocBuilder<GetSubCategoryStatsBloc, GetSubCategoryStatsState>(
      builder: (context, state) {
        final item = state.subCategoryStats?.firstWhere(
          (e) => e.subCategoryId == 7,
          orElse: () => const SubCategoryStatsModel(
            subCategoryId: 0,
            subCategoryName: '',
            completed: 0,
            notCompleted: 0,
            total: 0,
            completionRatePercentage: 0,
            totalPlannedDuration: '00:00:00',
            totalActualSpentTime: '00:00:00',
            totalPlannedDurationInSeconds: 0,
            totalActualSpentTimeInSeconds: 0,
            totalPlannedDurationInMinutes: 0,
            totalActualSpentTimeInMinutes: 0,
            totalPlannedDurationInHours: 0,
            totalActualSpentTimeInHours: 0,
            efficiencyPercentage: 0,
            timeVarianceSeconds: 0,
            timeVarianceHours: 0,
          ),
        );
        return ClockFace(
          duration: item?.totalActualSpentTime ?? "00:00:00",
          textStyle: textStyle.body.sbBody32.copyWith(
            color: color.textColors.textDarkPastelGreen,
          ),
        );
      },
    );
  }
}
