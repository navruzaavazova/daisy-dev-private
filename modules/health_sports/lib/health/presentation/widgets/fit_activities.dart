import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class FitActivities extends StatelessWidget {
  const FitActivities({
    super.key,
    this.bm,
    this.tempo,
    this.sleep,
    this.kcal,
    this.steps,
    this.distance,
    this.isMeters,
    this.tempoUnit = '/50',
  });

  final double? bm;
  final double? tempo;
  final Duration? sleep;
  final double? kcal;
  final double? steps;
  final double? distance;
  final bool? isMeters;

  /// Подпись к значению tempo. Native передаёт ' km/h' (скорость), external —
  /// оставляет дефолт '/50' (whoop strain).
  final String tempoUnit;

  static const _defaultBm = 0.0;
  static const _defaultTempo = 0.0;
  static const _defaultSleep = Duration(hours: 0, minutes: 0);
  static const _defaultKcal = 0.0;
  static const _defaultSteps = 0.0;
  static const _defaultDistance = 0.0;

  @override
  Widget build(BuildContext context) {
    final locale = context.healthLocale;
    final color = context.themes.colors;
    final icon = Assets.icons;
    final textStyle = context.themes.textStyles;
    final valueStyle = textStyle.body.cDSBBody14;
    final unitStyle = textStyle.body.cDRBody10;
    final displaySleep = sleep ?? _defaultSleep;
    final sleepHours = displaySleep.inHours;
    final sleepMinutes = displaySleep.inMinutes.remainder(60);

    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = 12.w;
        final leftWidth = 73.w;
        final middleWidth = 100.w;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FitContainer(
              bgColor: color.containerColors.pinkHealth,
              width: leftWidth,
              height: 136.h,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 9.w, horizontal: 6.w),
                child: Column(
                  spacing: 8.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FitIcon(
                      icon: icon.icHeart,
                    ),
                    MetricRichText(
                      parts: [
                        MetricTextPart(
                          text: _formatNumber(bm ?? _defaultBm),
                          style: valueStyle,
                        ),
                        MetricTextPart(text: locale.bm, style: unitStyle),
                      ],
                    ),
                    Spacer(),
                    MetricRichText(
                      parts: [
                        MetricTextPart(
                          text: _formatNumber(tempo ?? _defaultTempo),
                          style: valueStyle,
                        ),
                        MetricTextPart(text: tempoUnit, style: unitStyle),
                      ],
                      label: locale.tempo,
                      labelStyle: unitStyle,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Column(
              children: [
                FitContainer(
                  bgColor: color.containerColors.purpleHealth,
                  opacityOfBg: 0.6,
                  width: middleWidth,
                  height: 64.h,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.w, horizontal: 6.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FitIcon(
                          icon: icon.icMoon,
                          padding: 3.w,
                          size: 14.w,
                        ),
                        MetricRichText(
                          parts: [
                            MetricTextPart(
                              text: sleepHours.toString(),
                              style: valueStyle,
                            ),
                            MetricTextPart(text: 'h', style: unitStyle),
                            MetricTextPart(
                              text: sleepMinutes.toString().padLeft(2, '0'),
                              style: valueStyle,
                            ),
                            MetricTextPart(text: 'm', style: unitStyle),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: gap),
                FitContainer(
                  bgColor: color.containerColors.yellowHealth,
                  width: middleWidth,
                  height: 57.h,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 7.w, horizontal: 6.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FitIcon(
                          icon: icon.icFire,
                          padding: 5.w,
                          size: 11.h,
                        ),
                        SizedBox(width: 8.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              _formatNumber(kcal ?? _defaultKcal),
                              style: valueStyle.copyWith(
                                fontSize: 16.sp,
                              ),
                            ),
                            Text(
                              locale.kCal,
                              style: unitStyle,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 8),
            Expanded(
              child: FitContainer(
                bgColor: color.containerColors.greenHealth,
                width: double.infinity,
                height: 136.h,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FitIcon(
                              icon: icon.icPersonWalk,
                              padding: 3.w,
                              size: 14.h,
                            ),
                            SizedBox(width: 8.w),
                            MetricRichText(
                              parts: [
                                MetricTextPart(
                                  text: _formatDistance(
                                    isMeters == true
                                        ? (distance ?? _defaultDistance) * 0.000621371
                                        : (distance ?? _defaultDistance),
                                  ),
                                  style: valueStyle,
                                ),
                                MetricTextPart(text: locale.miles, style: unitStyle),
                              ],
                            ),
                            const Spacer(),
                            Column(
                              children: [
                                Text(
                                  _formatNumber(kcal ?? _defaultKcal),
                                  style: valueStyle.copyWith(
                                    fontSize: 12.sp,
                                  ),
                                ),
                                SizedBox(
                                  height: 40.h,
                                  width: 40.w,
                                  child: Text(
                                    locale.kCalBurned,
                                    style: unitStyle.copyWith(
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _formatNumber(steps ?? _defaultSteps),
                                  style: valueStyle.copyWith(
                                    fontSize: 24.sp,
                                  ),
                                ),
                                Text(
                                  locale.steps,
                                  style: unitStyle.copyWith(
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            icon.chevronRight.svg(
                              width: 18.w,
                              height: 18.h,
                            ),
                          ],
                        ),
                      ]),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatNumber(double value) {
    if (value % 1 == 0) {
      return value.toStringAsFixed(0);
    }
    return value.toStringAsFixed(1);
  }

  String _formatDistance(double value) {
    return value.toStringAsFixed(2);
  }
}
