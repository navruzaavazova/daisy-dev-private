import 'dart:ui';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HeartBlood extends StatelessWidget {
  const HeartBlood({
    super.key,
    required this.heartRate,
    required this.bloodPressureSystolic,
    required this.bloodPressureDiastolic,
  });

  final String heartRate;
  final String bloodPressureSystolic;
  final String bloodPressureDiastolic;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    return Row(
      spacing: 12.w,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(39.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 12,
                sigmaY: 12,
                tileMode: TileMode.decal,
              ),
              child: GlowingButton(
                  onPressed: null,
                  borderRadius: 39.r,
                  height: 159.h,
                  width: double.infinity,
                  glassColor: color.button.heartGreen.withValues(
                    alpha: 0.1,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 10.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FitIcon(
                          icon: icon.icCardiogram,
                          size: 24.w,
                          padding: 19.w,
                          borderRadius: 31.r,
                          opacity: 0.48,
                        ),
                        Spacer(),
                        Text(
                          locale.heartPressure,
                          style: textStyle.body.sfRBody16,
                        ),
                        MetricRichText(
                          spacing: 1.w,
                          parts: [
                            MetricTextPart(
                              text: heartRate,
                              style: textStyle.body.oRBody12.copyWith(
                                fontSize: 32.sp,
                              ),
                            ),
                            MetricTextPart(
                              text: ' bpm',
                              style: textStyle.body.oRBody12.copyWith(
                                fontSize: 20.sp,
                                color: color.textColors.textSoft400,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(39.r),
            child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 12,
                  sigmaY: 12,
                  tileMode: TileMode.decal,
                ),
              child: GlowingButton(
                onPressed: null,
                borderRadius: 39.r,
                height: 159.h,
                width: double.infinity,
                glassColor: color.button.bgSub300.withValues(
                  alpha: 0.7,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 18.w,
                    vertical: 10.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FitIcon(
                        icon: icon.icBlood,
                        size: 24.w,
                        padding: 19.w,
                        opacity: 0.6,
                        borderRadius: 31.r,
                      ),
                      Spacer(),
                      Text(
                        locale.bloodPressure,
                        style: textStyle.body.sfRBody16,
                      ),
                      MetricRichText(
                        spacing: 1.w,
                        parts: [
                          MetricTextPart(
                            text: bloodPressureSystolic,
                            style: textStyle.body.oRBody12.copyWith(
                              fontSize: 32.sp,
                            ),
                          ),
                          MetricTextPart(
                            text: '/$bloodPressureDiastolic',
                            style: textStyle.body.oRBody12.copyWith(
                              fontSize: 20.sp,
                              color: color.textColors.textSoft400,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
