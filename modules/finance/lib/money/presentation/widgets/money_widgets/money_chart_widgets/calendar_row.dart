import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class CalendarRow extends StatelessWidget {
  const CalendarRow({
    super.key,
    required this.points,
    required this.selectedIndex,
    required this.onTap,
  });
  final List<ChartPoint> points;
  final int selectedIndex;
  final Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Column(
      spacing: 6.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            40,
            (i) => Container(
              width: 1.w,
              height: 9.h,
              decoration: BoxDecoration(
                color: color.chartColors.white.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 40.h,
          width: double.infinity,
          child: Row(
            children: [
              GestureDetector(
                onTap:
                    selectedIndex > 0 ? () => onTap(selectedIndex - 1) : null,
                child: asset.chevronLeft.svg(
                  width: 6.w,
                  height: 6.h,
                  colorFilter: ColorFilter.mode(
                    selectedIndex > 0
                        ? color.button.bgSecondary
                        : color.button.bgSecondary.withValues(
                            alpha: 0.4,
                          ),
                    BlendMode.dstIn,
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(points.length, (i) {
                    final isSelected = i == selectedIndex;
                    return GestureDetector(
                      onTap: () => onTap(i),
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        padding: EdgeInsets.symmetric(
                            horizontal: 7.w, vertical: 3.h),
                        decoration: isSelected
                            ? BoxDecoration(
                                color: color.button.bgPrimary.withValues(
                                  alpha: 0.3,
                                ),
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: color.button.bgPrimary.withValues(
                                      alpha: 0.7,
                                    ),
                                    width: 1),
                              )
                            : null,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              points[i].label.split('\n')[0],
                              style: isSelected
                                  ? textStyle.body.sbBody9
                                  : textStyle.body.sbBody9.copyWith(
                                      color: color.textColors.textWhite
                                          .withValues(
                                        alpha: 0.5,
                                      ),
                                    ),
                            ),
                            if (points[i].label.contains('\n'))
                              Text(
                                points[i].label.split('\n')[1],
                                style: isSelected
                                    ? textStyle.body.sbBody9
                                    : textStyle.body.sbBody9.copyWith(
                                        color: color.textColors.textWhite
                                            .withValues(
                                          alpha: 0.5,
                                        ),
                                      ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              GestureDetector(
                onTap: selectedIndex < points.length - 1
                    ? () => onTap(selectedIndex + 1)
                    : null,
                child: asset.chevronRight.svg(
                  width: 6.w,
                  height: 6.h,
                  colorFilter: ColorFilter.mode(
                    selectedIndex > 0
                        ? color.button.bgSecondary
                        : color.button.bgSecondary.withValues(
                            alpha: 0.4,
                          ),
                    BlendMode.dstIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
