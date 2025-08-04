import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class DynamicActivityChart extends StatefulWidget {
  const DynamicActivityChart({super.key});

  @override
  State<DynamicActivityChart> createState() => _DynamicActivityChartState();
}

class _DynamicActivityChartState extends State<DynamicActivityChart>
    with TickerProviderStateMixin {
  final List<int> dates = [21, 22, 23, 24, 25, 26, 27];
  final List<String> weekDays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat'
  ];
  final List<int> completedList = [2, 5, 3, 8, 4, 4, 6];
  final List<int> totalList = [10, 12, 9, 10, 10, 12, 14];

  int selectedIndex = 4;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onDateSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
    _animationController.reset();
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return SizedBox(
      height: 244.h,
      child: Padding(
        padding: EdgeInsets.only(
          top: 13.h,
          left: 8.w,
          right: 8.w,
          bottom: 14.h,
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              child: Padding(
                padding: EdgeInsets.only(left: 7.w),
                child: Column(
                  children: [
                    Text(
                      '${locale.activity}:',
                      style: textStyle.body.sbBody14,
                    ),
                    Text(
                      '${locale.week}/${locale.month}',
                      style: textStyle.body.rBody9.copyWith(
                        color: color.textColors.textDarkPastelGreen,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 1. Chart (bottom layer)
            Positioned.fill(
              bottom: 12.h,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return CustomPaint(
                    painter: ActivityChartPainter(
                      completedList: completedList,
                      totalList: totalList,
                      selectedIndex: selectedIndex,
                      animation: _animation.value,
                      highGradient: color.chartColors.highGradientColor,
                      lowGradient: color.chartColors.lowGradientColor,
                      mediumGradient: color.chartColors.mediumGradientColor,
                    ),
                    size: Size(double.infinity, 133.h),
                  );
                },
              ),
            ),

            // 2. Calendar (middle layer)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CalendarSlider(
                dates: dates,
                weekDays: weekDays,
                selectedIndex: selectedIndex,
                onDateSelected: _onDateSelected,
                textStyleActive: textStyle.body.bBody9,
                textStyleInActive: textStyle.body.rBody9,
              ),
            ),

            // 3. Activity line and text (top layer)
          ],
        ),
      ),
    );
  }
}
