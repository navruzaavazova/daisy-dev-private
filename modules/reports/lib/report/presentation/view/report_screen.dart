import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.router});
  final ReportRouter router;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int categorySelected = 0;
  String periodSelected = 'Week';
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,
      appBar: CustomAppBar(
        title: locale.historyReports,
        avatar: CustomAvatar(
          onTap: () => widget.router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 2,
          imageUrl:
              'https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D',
        ),
        leftIconPress: () => widget.router.back(context),
        leftIcon: asset.backMain.svg(
          width: 17.w,
          height: 16.h,
        ),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.moneyIcon.svg(
          width: 21.w,
          height: 21.h,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: 10.w,
        ),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 10.h,
                ),
                child: ReportSegmentedController(
                  segment1: locale.week,
                  segment2: locale.month,
                  onSegmentChosen: (value) {
                    setState(() {
                      periodSelected = value;
                    });
                  },
                  height: 31.h,
                ),
              ),
              CircleMenu(
                selectedIndex: categorySelected,
                onSelected: (index) {
                  setState(() => categorySelected = index);
                },
              ),
              CommonContainer(
                borderRadius: 15.r,
                borderColor: color.containerColors.greenBorderColor.withValues(
                  alpha: 0.7,
                ),
                bgColor: color.containerColors.bgColor,
                child: PercentageLevel(
                  percentage: 76.5,
                ),
              ),
              CommonContainer(
                borderRadius: 15.r,
                borderColor: color.containerColors.greenBorderColor.withValues(
                  alpha: 0.7,
                ),
                bgColor: color.containerColors.bgColor,
                child: StatisticsLevel(
                  planned: [10, 8, 12, 3, 6, 10, null],
                  completed: [8, 6, 12, 1, null, 9, 4],
                  plannedCount: 59,
                  completedCount: 40,
                  isWeek: periodSelected == 'Week',
                ),
              ),
              CommonContainer(
                borderRadius: 15.r,
                borderColor: color.containerColors.greenBorderColor.withValues(
                  alpha: 0.7,
                ),
                bgColor: color.containerColors.bgColor,
                child: TimeLevel(duration: '23:30:00'),
              ),
              HistoryAnalysis(
                isLoading: false,
                analysisText:
                    "skwjgfbewiougbwquibgq34iubg3i4ubgoq3iub43bu4oqr3biguqiwrebguvwieubgfwefgfgdghdfhdfghfghgfhfghfgfghfgfghfbigvoiewur",
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  locale.history,
                  style: textStyle.body.rBody14.copyWith(
                    color: color.textColors.textWhite,
                    decoration: TextDecoration.underline,
                    decorationColor: color.textColors.textWhite,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        color: color.bgColors.bgCadmiumGreen,
        padding: EdgeInsets.only(
          left: 10.w,
          right: 10.w,
          top: 5.h,
          bottom: 20.h,
        ),
        child: const AssistantTextField(),
      ),
    );
  }
}
