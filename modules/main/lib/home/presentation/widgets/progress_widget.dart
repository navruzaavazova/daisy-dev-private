import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class ProgressWidget extends StatefulWidget {
  const ProgressWidget({
    super.key,
    this.module = const StatisticsDiModule(),
  });


  final StatisticsDiModule module;

  @override
  State<ProgressWidget> createState() => _ProgressWidgetState();
}

class _ProgressWidgetState extends State<ProgressWidget> {
  String selectedSegment = 'day'; // по умолчанию показываем день

  @override
  Widget build(BuildContext context) {
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer(
        create: (_) => widget.module.get<CategoryStatsBloc>(),
        builder: (_, bloc) {
          return BlocProvider(
            create: (_) => bloc,
            child: Padding(
              padding:
                  EdgeInsets.only(top: 12.h, bottom: 8.h, right: 12.w, left: 15.w),
              child: BlocBuilder<CategoryStatsBloc, CategoryStatsState>(
                builder: (context, state) {
                  final categories = state.categoryStats;
                   final work = categories?.firstWhere((e) => e.categoryId == 1);
        final family = categories?.firstWhere((e) => e.categoryId == 3);
        final health = categories?.firstWhere((e) => e.categoryId == 2);
        final leisure = categories?.firstWhere((e) => e.categoryId == 4);
        final money = categories?.firstWhere((e) => e.categoryId == 5);
        int percFor(CategoryStatsResponseModel? data) =>
            data?.completionRatePercentage.toInt() ?? 0;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 4.h),
                        child: Text(
                          "${locale.progress}:",
                          style: textStyle.body.sbBody14,
                        ),
                      ),

                      // Прогресс по категориям
                      ProgressTextSlider(
                        name: locale.work,
                        value: "${percFor(work)}",
                        textStyle: textStyle.body.rBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                        valueStyle: textStyle.body.bBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                      ),
                      ProgressTextSlider(
                        name: locale.family,
                        value:  "${percFor(family)}",
                        textStyle: textStyle.body.rBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                        valueStyle: textStyle.body.bBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                      ),
                      ProgressTextSlider(
                        name: locale.rest,
                        value:  "${percFor(leisure)}",
                        textStyle: textStyle.body.rBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                        valueStyle: textStyle.body.bBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                      ),
                      ProgressTextSlider(
                        name: locale.money,
                        value:  "${percFor(money)}",
                        textStyle: textStyle.body.rBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                        valueStyle: textStyle.body.bBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                      ),
                      ProgressTextSlider(
                        name: locale.health,
                        value:  "${percFor(health)}",
                        textStyle: textStyle.body.rBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                        valueStyle: textStyle.body.bBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                      ),
                      Spacer(),

                      // Сегмент выбора день / месяц
                      Padding(
                        padding: EdgeInsets.only(top: 4.h),
                        child: CustomSegmentedControl(
                          segment1: locale.day,
                          segment2: locale.month,
                          selectedSegment: selectedSegment,
                          onSegmentChosen: (value) {
                            setState(() {
                              selectedSegment = value;
                            });

                            final now = DateTime.now().toUtc();
                            late DateTime startTime;
                            late DateTime endTime;

                            if (value.toLowerCase() == 'day' || value == locale.day) {
                              // начало и конец текущего дня
                              startTime = DateTime.utc(
                                now.year,
                                now.month,
                                now.day,
                                0,
                                0,
                                0,
                              );
                              endTime = DateTime.utc(
                                now.year,
                                now.month,
                                now.day,
                                23,
                                59,
                                59,
                              );
                            } else {
                              // начало и конец текущего месяца
                              startTime = DateTime.utc(now.year, now.month, 1);
                              endTime = DateTime.utc(
                                now.year,
                                now.month + 1,
                                0,
                                23,
                                59,
                                59,
                              );
                            }

                            context.read<CategoryStatsBloc>().add(
                                  SetCategoryStatsEvent(
                                    startTime: startTime,
                                    endTime: endTime,
                                  ),
                                );
                          },
                          height: 20.h,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        }
      ),
    );
  }
}
