import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyChartControlling extends StatefulWidget {
  const MoneyChartControlling({super.key});

  @override
  State<MoneyChartControlling> createState() => _MoneyChartControllingState();
}

class _MoneyChartControllingState extends State<MoneyChartControlling>
    with TickerProviderStateMixin {
  late AnimationController _chartAnimationController;
  late Animation<double> _chartAnimation;
  String selectedPeriod = 'Week';
  int selectedTimeIndex = 6;
  late List<ChartPoint> weekPoints;
  late List<ChartPoint> monthPoints;
  late List<ChartPoint> yearPoints;

  @override
  void initState() {
    super.initState();
    weekPoints = generateWeekPoints();
    monthPoints = generateMonthPoints();
    yearPoints = generateYearPoints();
    _chartAnimationController = AnimationController(
      duration: Duration(
        milliseconds: 1500,
      ),
      vsync: this,
    );

    _chartAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _chartAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _chartAnimationController.forward();
  }

  void changePeriod(String period) {
    setState(() {
      selectedPeriod = period;
      selectedTimeIndex = 6;
    });
    _chartAnimationController.reset();
    _chartAnimationController.forward();
  }

  void navigateTime(int direction) {
    final points = getPointsForCurrentPeriod();
    setState(() {
      if (direction == -1 && selectedTimeIndex > 0) {
        selectedTimeIndex--;
      } else if (direction == 1 && selectedTimeIndex < points.length - 1) {
        selectedTimeIndex++;
      }
    });
  }

  List<ChartPoint> getPointsForCurrentPeriod() {
    if (selectedPeriod == 'Week') return weekPoints;
    if (selectedPeriod == 'Month') return monthPoints;
    return yearPoints;
  }

  @override
  void dispose() {
    _chartAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final points = getPointsForCurrentPeriod();
    final chartData = points[selectedTimeIndex].values;

    return Column(
      children: [
        CustomSegmentedControl(
          segment1: locale.week,
          segment2: locale.month,
          segment3: locale.year,
          onSegmentChosen: (value) {
            changePeriod(value);
          },
          height: 20.h,
          width: 228.w,
        ),

        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 10.h,
          ),
          child: AnimatedBuilder(
            animation: _chartAnimation,
            builder: (context, child) {
              return MoneyChart(
                animation: _chartAnimation.value,
                height: 62.h,
                data: chartData,
              );
            },
          ),
        ),
        // Time Navigation + Calendar
        CalendarRow(
          selectedIndex: selectedTimeIndex,
          onTap: (i) {
            setState(() {
              selectedTimeIndex = i;
              _chartAnimationController.reset();
              _chartAnimationController.forward();
            });
          },
          points: points,
        ),
      ],
    );
  }
}
