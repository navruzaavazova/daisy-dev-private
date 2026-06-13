import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class EnergyIndicator extends StatelessWidget {
  const EnergyIndicator({
    super.key,
    required this.value,
  });

  final double value;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    final icon = Assets.icons;

    final clamped = value.clamp(0, 100);
    final activeBars = (clamped / 20).ceil();

    return CommonContainer(
      width: double.infinity,
      height: 102.h,
      borderRadius: 31.r,
      borderColor: Colors.transparent,
      bgColor: color.containerColors.brown100,
      child: Padding(
        padding: EdgeInsets.only(left: 7.r, right: 20.r, top: 7.r, bottom: 7.r),
        child: Row(
          children: [
            Expanded(
              child: CommonContainer(
                borderRadius: 25.r,
                borderColor: Colors.transparent,
                bgColor: color.bgColors.bgWhite,
                child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 4.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        spacing: 10.w,
                        children: [
                          /// бары
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              5,
                              (index) => Container(
                                margin: EdgeInsets.only(right: 5.w),
                                width: 5.w,
                                height: 46.h,
                                decoration: BoxDecoration(
                                  color: index < activeBars
                                      ? color.containerColors.brown100
                                      : color.containerColors.bgWeak50,
                                  borderRadius: BorderRadius.circular(100.r),
                                ),
                              ),
                            ),
                          ),

                          /// блок с иконкой
                          CommonContainer(
                            borderRadius: 22.r,
                            height: 79.h,
                            width: 41.w,
                            borderColor: color.colorTransparent.transparent,
                            bgColor: color.containerColors.bgWeak50,
                            child: Center(
                              child: icon.icEnergy.svg(
                                width: 24.w,
                                height: 24.h,
                              ),
                            ),
                          ),
                        ],
                      ),
                ),
              ),
            ),
            SizedBox(width: 30.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${value.toStringAsFixed(0)}%',
                  style: textStyle.body.oRBody32.copyWith(
                    color: color.textColors.textBrown800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  locale.energy,
                  style: textStyle.body.oRBody14.copyWith(
                    color: color.textColors.textBrown800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
