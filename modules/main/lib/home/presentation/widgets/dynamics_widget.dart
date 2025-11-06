import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class DynamicsWidget extends StatefulWidget {
  const DynamicsWidget({super.key});

  @override
  State<DynamicsWidget> createState() => _DynamicsWidgetState();
}

class _DynamicsWidgetState extends State<DynamicsWidget> {
  int selectedIndex = 6; // по умолчанию — последний день недели (текущий)
  late DateTime startDate;
  late DateTime endDate;

  @override
  void initState() {
    super.initState();

    // определяем диапазон текущей недели (понедельник -> воскресенье)
    final now = DateTime.now();
    startDate = now.subtract(Duration(days: now.weekday - 1));
    endDate = startDate.add(const Duration(days: 6));

    context.read<DailyStatsBloc>().add(
          SetDailyStatsEvent(
            startTime: startDate,
            endTime: endDate,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    final color = context.themes.colors;

    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, right: 11.w, left: 10.w, top: 12.h),
      child: BlocBuilder<DailyStatsBloc, DailyStatsState>(
        builder: (context, state) {
          final activities = state.dailyStats ?? [];

          // если данные пустые — покажем "заглушку"
          if (activities.isEmpty) {
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${locale.dynamics}:",
                      style: textStyle.body.sbBody14,
                    ),
                    asset.rightUpArrowIcon.svg(width: 9.w, height: 9.h),
                  ],
                ),
                SizedBox(height: 10.h),
                Center(
                  child: Text(
                    "No data",
                    style: textStyle.body.rBody12.copyWith(
                      color: color.textColors.textWhite.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ],
            );
          }

          final bars = activities.map((e) {
            final progress =
                e.total == 0 ? 0.0 : (e.completed / e.total) * 100.0;
            return progress.clamp(0.0, 100.0);
          }).toList();

          // выбираем максимум для масштабирования
          final maxValue = bars.isEmpty ? 100.0 : bars.reduce((a, b) => a > b ? a : b);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Заголовок
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${locale.dynamics}:",
                    style: textStyle.body.sbBody14,
                  ),
                  GestureDetector(
                    onTap: () {
                      // TODO: если нужно — переход на экран статистики
                    },
                    child: asset.rightUpArrowIcon.svg(
                      width: 9.w,
                      height: 9.h,
                    ),
                  ),
                ],
              ),
              Spacer(),

              // Бары с данными
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 3.h,
                children: List.generate(bars.length, (i) {
                  return DynamicsBar(
                    value: bars[i],
                    maxHeight: 60.h,
                    width: 18.w,
                  );
                }),
              ),

              // Переключатель дней
              Padding(
                padding: EdgeInsets.only(top: 9.h),
                child: DailySegmentedControl(
                  selectedIndex: selectedIndex,
                  onDaySelected: (index) {
                    setState(() => selectedIndex = index);

                    // выберем конкретную дату в текущей неделе
                    final selectedDay = startDate.add(Duration(days: index));

                    context.read<DailyStatsBloc>().add(
                          SetDailyStatsEvent(
                            startTime: selectedDay,
                            endTime: selectedDay.add(
                              const Duration(hours: 23, minutes: 59, seconds: 59),
                            ),
                          ),
                        );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
