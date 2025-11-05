import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthRecordWidget extends StatelessWidget {
  const HealthRecordWidget({
    super.key,
    required this.units,
    required this.value,
    required this.source,
    required this.onEditTap,
    this.icon,
  });
  final String units;
  final double value;
  final String source;
  final Widget? icon;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    final asset = Assets.icons;
    return CommonContainer(
      width: double.infinity,
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor,
      bgColor: color.containerColors.bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 12.h,
          horizontal: 15.w,
        ),
        child: Column(
          spacing: 12.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("${locale.healthRecord}:",
                    style: textStyle.body.sbBody16
                        .copyWith(color: color.textColors.textDarkPastelGreen)),
                Spacer(),
                Row(
                  children: [
                    Text(
                      value.toStringAsFixed(0),
                      style: textStyle.body.sbBody16.copyWith(
                        color: color.textColors.textDarkPastelGreen,
                      ),
                    ),
                    SizedBox(
                      width: 4.w,
                    ),
                    Text(
                      units,
                      style: textStyle.body.rBody14.copyWith(
                        color: color.textColors.textDarkPastelGreen.withValues(
                          alpha: 0.7,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      "${locale.importedFrom}: ",
                      style: textStyle.body.rBody11.copyWith(
                        color: color.textColors.textWhite.withValues(
                          alpha: 0.7,
                        ),
                      ),
                    ),
                    Text(
                      source.toCapitalized(),
                      style: textStyle.body.rBody11,
                    ),
                  ],
                ),
                SizedBox(
                  width: 4.w,
                ),
                icon ?? SizedBox.shrink(),
                Spacer(),
                GestureDetector(
                  onTap: onEditTap,
                  child: Text(
                    locale.editRemove,
                    style: textStyle.body.rBody12.copyWith(
                      color: color.textColors.textWhite.withValues(
                        alpha: 0.5,
                      ),
                      decoration: TextDecoration.underline,
                      decorationColor: color.textColors.textWhite.withValues(
                        alpha: 0.5,
                      ),
                    ),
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
