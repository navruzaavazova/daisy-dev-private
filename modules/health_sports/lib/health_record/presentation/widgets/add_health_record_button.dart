import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class AddHealthRecordButton extends StatelessWidget {
  const AddHealthRecordButton({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    final asset = Assets.icons;
    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor,
      bgColor: color.containerColors.bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 18.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CommonContainer(
              borderRadius: 12.r,
              width: 44.w,
              height: 44.h,
              borderColor: color.colorTransparent.transparent,
              bgColor: color.button.bgPrimary,
              child: Padding(
                padding: const EdgeInsets.all(13.0),
                child: asset.plus.svg(),
              ),
            ),
            SizedBox(
              width: 8.w,
            ),
            Text(
              locale.addHealthRecord,
              style: textStyle.body.rBody16.copyWith(
                color: color.textColors.textWhite.withValues(
                  alpha: 0.7,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
