import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:actions/actions.dart';
import 'package:shimmer/shimmer.dart';

class ChallengesWidget extends StatefulWidget {
  const ChallengesWidget({
    super.key,
    required this.todayChallenges,
    required this.completed,
    required this.planned,
    required this.toActivities,
  });
  final String todayChallenges;
  final String completed;
  final String planned;
  final VoidCallback toActivities;

  @override
  State<ChallengesWidget> createState() => _ChallengesWidgetState();
}

class _ChallengesWidgetState extends State<ChallengesWidget> {
  @override
  void initState() {
    super.initState();
    context.read<GetActivitiesBloc>().add(
          FetchActivitiesEvent(),
        );
  }

  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.actionLocale;
    return BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
      builder: (context, state) {
        if (state.status.isSuccess) {
          final now = DateTime.now();
          final todayStart = DateTime(now.year, now.month, now.day);
          final todayEnd = todayStart.add(const Duration(days: 1));

          final activitiesToday =
              (state.activities?.results ?? []).where((activity) {
            final start = activity.startTime;
            final end = activity.endTime;
            return start.isBefore(todayEnd) && end.isAfter(todayStart);
          }).toList();

          final completed = activitiesToday
              .where((e) => ActionStatusEx.fromString(e.status).isCompleted)
              .length;

          // final planned = activitiesToday
          //     .where((e) => ActionStatusEx.fromString(e.status).isPlanned)
          //     .length;
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: widget.toActivities,
                child: GreenTopRectangle(
                  color: color.containerColors.pastelBgColor,
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 15.w,
                      top: 7.h,
                      right: 18.w,
                      bottom: 10.h,
                    ),
                    child: Column(
                      spacing: 4.h,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TitleCompletedPlanned(
                              title: widget.todayChallenges,
                              completed: widget.completed,
                              planned: widget.planned,
                              subtitleColor: color.textColors.textWarmBlack,
                            ),
                            Text(
                              "$completed/${activitiesToday.length}",
                              style: textStyle.body.sbBody32,
                            ),
                          ],
                        ),
                        EfficiencyLevel(
                          value: completed,
                          width: 322.w,
                          height: 11.h,
                          borderWidth: 2.h,
                          fillColor: color.progressColors.darkIndicatorColor,
                          bgColor: color.bgColors.transparent,
                          borderColor: color.progressColors.darkIndicatorColor,
                          maxValue: activitiesToday.length,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 13.h,
                  left: 15.w,
                  right: 16.w,
                  bottom: 10.h,
                ),
                child: Column(
                  children: [
                    if (activitiesToday.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        child: Text(
                          locale.noActivitiesYet,
                          style: textStyle.body.mBody14,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ...(_showAll ? activitiesToday : activitiesToday.take(3))
                        .map((e) {
                      return ChallengeTaskTile(
                        task: ChallengeTask(
                          title: e.title,
                          status: ActionStatusEx.fromString(
                            e.status,
                          ),
                        ),
                      );
                    }),
                    if (activitiesToday.length > 3)
                      SizedBox(
                        height: 13.h,
                        width: 13.w,
                        child: GestureDetector(
                          child: Icon(
                              _showAll
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                              color: color.button.bgPrimary,
                              size: 13),
                          onTap: () => setState(() => _showAll = !_showAll),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        }
        return Column(mainAxisAlignment: MainAxisAlignment.start, children: [
          GreenTopRectangle(
              color: color.containerColors.pastelBgColor,
              child: Shimmer.fromColors(
                baseColor: color.bgColors.bgWarmBlack.withValues(
                  alpha: 0.7,
                ),
                highlightColor: color.bgColors.bgWarmBlack,
                child: Container(
                  margin:
                      EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
                  height: 20.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              )),
          ...List.generate(3, (index) {
            return Shimmer.fromColors(
              baseColor: color.containerColors.pantoneBgColor.withValues(
                alpha: 0.5,
              ),
              highlightColor: color.containerColors.pantoneBgColor,
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                height: 15.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          }),
        ]);
      },
    );
  }
}
