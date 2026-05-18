import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import '../../../../localization/locale.dart';

class TaskTopRow extends StatelessWidget {
  const TaskTopRow({super.key, required this.back});
  final VoidCallback back;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final locale = context.workLocale;
    final color = context.themes.colors;
    final icon = Assets.icons;
    return Row(
      spacing: 12.w,
      children: [
        CustomButton(
          onPressed: back,
          borderRadius: 26.5.r,
          height: 40.h,
          width: 40.w,
          borderColor: color.button.bgSecondary,
          buttonColor: color.button.bgSub,
          child: icon.chevronLeft.svg(
            width: 18.w,
            height: 18.h,
          ),
        ),
        Column(
          children: [
            Text(
              locale.taskDetails,
              style: textStyle.body.cDSBBody18.copyWith(
                color: color.textColors.textGrey900,
              ),
            ),
            Text(
              locale.youCanEditDelete,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textGrey800,
              ),
            ),
          ],
        ),
        Spacer(),
        CustomButton(
          onPressed: back,
          borderRadius: 26.5.r,
          height: 40.h,
          width: 40.w,
          borderColor: color.button.bgSecondary,
          buttonColor: color.button.bgSub,
          child: icon.workClose.svg(
            width: 18.w,
            height: 18.h,
          ),
        ),
      ],
    );
  }
}
