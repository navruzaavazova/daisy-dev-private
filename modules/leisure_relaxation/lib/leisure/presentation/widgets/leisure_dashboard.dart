import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureDashboard extends StatefulWidget {
  const LeisureDashboard({super.key});

  @override
  State<LeisureDashboard> createState() => _LeisureDashboardState();
}

class _LeisureDashboardState extends State<LeisureDashboard> {
  @override
  void initState() {
    super.initState();
    context.read<BalanceStatsBloc>().add(SetBalanceStatsEvent(period: 'week'));
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Padding(
      padding: EdgeInsets.only(
        top: 13.h,
        bottom: 15.h,
        left: 12.w,
        right: 12.w,
      ),
      child: BlocBuilder<BalanceStatsBloc, BalanceStatsState>(
          builder: (context, state) {
        final leisure = state.balanceStats?.data.firstWhere(
          (e) => e.categoryId == 4,
          orElse: () => BalanceStatsResponseModel(
            categoryId: 4,
            categoryName: "Leisure",
            categorySlug: 'leisure',
            plannedHours: 0,
            actualHours: 0,
            plannedDuration: "",
            actualDuration: "",
            difference: 0,
            percentage: 0,
            balanceStatus: "norm",
            subcategories: [],
            period: "",
            startDate: "",
            endDate: "",
          ),
        );

        final totalDuration = leisure?.actualDuration ?? "00:00:00";
        final categories = leisure?.subcategories ?? [];

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              spacing: 5.h,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      locale.restTime,
                      style: textStyle.body.sbBody14,
                    ),
                    ClockFace(
                      duration: totalDuration,
                      textStyle: textStyle.body.sbBody32.copyWith(
                        color: color.textColors.textDarkPastelGreen,
                      ),
                    ),
                  ],
                ),
                LeisureRecommendation(),
              ],
            ),
            Column(
              spacing: 6.h,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 3.h,
                    bottom: 11.h,
                  ),
                  child: CustomSegmentedControl(
                    width: 158.w,
                    segment1: locale.week,
                    segment2: locale.month,
                    onSegmentChosen: (value) {
                      if (value == locale.week) {
                        context.read<BalanceStatsBloc>().add(
                              SetBalanceStatsEvent(
                                period: 'week',
                              ),
                            );
                      } else {
                        context.read<BalanceStatsBloc>().add(
                              SetBalanceStatsEvent(
                                period: 'month',
                              ),
                            );
                      }
                    },
                    height: 20.h,
                  ),
                ),
                if (categories.isNotEmpty)
                  ...categories.map(
                    (sub) => LeisureDashActivity(
                      title: sub.subcategoryName,
                      duration: sub.actualDuration,
                    ),
                  ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
