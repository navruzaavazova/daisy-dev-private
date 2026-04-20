import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';
import 'package:common_base/common_base.dart';

class WorkStudyScreen extends StatefulWidget {
  const WorkStudyScreen({
    super.key,
    required this.router,
  });
  final WorkStudyRouter router;

  @override
  State<WorkStudyScreen> createState() => _WorkStudyScreenState();
}

class _WorkStudyScreenState extends State<WorkStudyScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: color.bgColors.bgWeak50,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 26.w,
            vertical: 34.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MainTopBar(
                back: () => widget.router.navigateToBack(context),
                title: locale.work,
                icon: Padding(
                  padding: EdgeInsets.all(17),
                  child: asset.workNotificationRed.svg(
                    width: 18.w,
                    height: 18.h,
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              Expanded(
                child: ListView(
                  children: [
                    CustomCalendar(onDateSelected: (date) {
                      print(date);
                    }),
                    // CommonContainer(
                    //   borderRadius: 12.8.r,
                    //   borderColor: color.button.bgSecondary,
                    //   bgColor: color.button.bgSub,
                    //   child: Padding(
                    //     padding: EdgeInsets.symmetric(
                    //       vertical: 6.6.h,
                    //       horizontal: 14.w,
                    //     ),
                    //     child: Column(
                    //       children: [
                    //         Padding(
                    //           padding: EdgeInsets.only(
                    //             top: 10.4.h,
                    //             right: 11.w,
                    //             bottom: 17.h,
                    //           ),
                    //           child: TodayRow(
                    //             tapPlus: () {},
                    //             tapCalendar: () {},
                    //           ),
                    //         ),
                    //         SingleLine(
                    //           width: double.infinity,
                    //           height: 1,
                    //           color: color.button.bgGrey200,
                    //         ),
                    //         SizedBox(height: 16.h),
                    //         WorkBars(
                    //           onSelected: (index) {},
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    Padding(
                      padding: EdgeInsets.only(
                        top: 20.h,
                        bottom: 10.h,
                      ),
                      child: Text(
                        locale.taskList,
                        style: textStyle.heading.cDSBHead30,
                      ),
                    ),
                    WorkTaskWidget(
                      onTap: () {
                        showGeneralDialog(
                                        context: context,
                                        barrierDismissible: true,
                                        barrierLabel: "Close",
                                        barrierColor: color.bgColors.bgBlack
                                            .withValues(alpha: 0.7),
                                        pageBuilder: (context, _, __) {
                                          return GestureDetector(
                                            onTap: () => Navigator.pop(
                                                context),

                                            child: ContactDialog(
                                              name: 'Sophia Williams',
                                              imageUrl: '',
                                              toCall: (){},
                                            ),
                                          );
                                        },
                                      );

                      },
                        description:
                            'Complete the remaining screens and finalise all layouts as per the...'),
                    WorkTaskWidget(
                      description:
                          'Complete the remaining screens and finalise all layouts as per the...',
                      isCompleted: true,
                    ),
                    WorkTaskWidget(
                      description:
                          'Complete the remaining screens and finalise all layouts as per the...',
                      isCompleted: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
