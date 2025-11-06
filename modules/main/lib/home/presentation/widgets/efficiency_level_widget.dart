import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class EfficiencyLevelWidget extends StatefulWidget {
  const EfficiencyLevelWidget({
    super.key,
    required this.value,
  });
  final String value;

  @override
  State<EfficiencyLevelWidget> createState() => _EfficiencyLevelWidgetState();
}

class _EfficiencyLevelWidgetState extends State<EfficiencyLevelWidget> {
  @override
  void initState() {
    super.initState();
    context.read<SummaryStatsBloc>().add(
          SetSummaryStatsEvent(
            startTime: DateTime.now().toUtc().subtract(
                  Duration(
                    days: 30,
                  ),
                ),
            endTime: DateTime.now().toUtc(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.only(bottom: 2.h, right: 12.w, left: 18.w, top: 8.h),
      child: BlocBuilder<SummaryStatsBloc, SummaryStatsState>(
          builder: (context, state) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${locale.efficiencyLevel}:",
                        style: textStyle.body.sbBody14,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return EfficiencyLevel(
                            value: state.summaryStats?.completionRatePercentage
                                    .toInt() ??
                                0,
                            width: constraints.maxWidth,
                            height: 17.h,
                            fillColor: color.progressColors.highColor,
                            bgColor: color.bgColors.transparent,
                            borderWidth: 2,
                            borderColor: color.progressColors.highColor,
                            maxValue: 100,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 25.w,
                ),
                Text(
                  "${state.summaryStats?.completionRatePercentage.toInt() ?? 0}%",
                  style: textStyle.body.sbBody52,
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
