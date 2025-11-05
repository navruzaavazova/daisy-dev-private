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
        startTime: DateTime.now().toUtc(), endTime: DateTime.now().toUtc(),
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
       final item = state.subCategoryStats
    ?.firstWhere((e) => e.subcategoryId == 7,);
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
