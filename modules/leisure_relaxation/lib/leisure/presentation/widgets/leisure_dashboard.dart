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
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));

    context.read<GetSubCategoryStatsBloc>().add(
          SetGetSubCategoryStatsEvent(
            categoryId: 4,
            startTime: startDate,
            endTime: endDate,
          ),
        );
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
      child: BlocBuilder<GetSubCategoryStatsBloc, GetSubCategoryStatsState>(
        builder: (context, state) {
          final categories = state.subCategoryStats ?? [];

          
           final totalDuration = categories.fold<int>(
            0,
            (sum, e) => sum + e.totalActualSpentTimeInSeconds!.toInt(),
          );

          String formatDuration(int seconds) {
            final h = (seconds ~/ 3600).toString().padLeft(2, '0');
            final m = ((seconds % 3600) ~/ 60).toString().padLeft(2, '0');
            final s = (seconds % 60).toString().padLeft(2, '0');
            return '$h:$m:$s';
          }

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
                        duration: formatDuration(totalDuration),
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
                        final now = DateTime.now();
                        late DateTime start, end;

                        if (value == locale.week) {
                          start = now.subtract(Duration(days: now.weekday - 1));
                          end = start.add(const Duration(days: 6));
                        } else {
                          start = DateTime(now.year, now.month, 1);
                          end = DateTime(now.year, now.month + 1, 0);
                        }

                        context.read<GetSubCategoryStatsBloc>().add(
                              SetGetSubCategoryStatsEvent(
                                categoryId: 4,
                                startTime: start,
                                endTime: end,
                              ),
                            );
                      },
                      height: 20.h,
                    ),
                  ),
                  if (categories.isNotEmpty)
                    ...categories.map(
                      (sub) => LeisureDashActivity(
                        title: sub.subCategoryName ?? 'Unknown',
                        duration: formatDuration(sub.totalActualSpentTimeInSeconds ?? 0))

                    )
                ],
              ),
            ],
          );
        }
      ),
    );
  }
}
