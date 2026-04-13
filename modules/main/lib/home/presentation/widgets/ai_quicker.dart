import 'dart:ui';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class AIQuicker extends StatelessWidget {
  const AIQuicker({
    super.key,
    required this.goBack,
    required this.goVoice,
  });
  final VoidCallback goBack;
  final VoidCallback goVoice;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.mainLocale;
    final icon = Assets.icons;
    final image = Assets.images;

    return Material(
      color:  Colors.transparent,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 54.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            image.aiPetalDark.image(
              width: 62.w,
              height: 62.h,
            ),
            SizedBox(
              width: 249.w,
              child: Text(
                textAlign: TextAlign.center,
                locale.askDaisyAIToCompleteQuicker,
                style: textStyle.body.cDSBBody18.copyWith(
                  color: color.textColors.textWhite,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            QuickerButton(
              onPressed: goVoice,
              title: locale.finance,
              image: image.financeDark,
            ),
            QuickerButton(
              onPressed: goVoice,
              title: locale.family,
              image: image.familyDark,
            ),
            QuickerButton(
              onPressed: goVoice,
              title: locale.health,
              image: image.heartDark,
            ),
            QuickerButton(
              onPressed: goVoice,
              title: locale.work,
              image: image.workDark,
            ),
            QuickerButton(
              onPressed: goVoice,
              title: locale.relax,
              image: image.relaxDark,
            ),
            GlowingButton(
              onPressed: goBack,
              borderRadius: 40.r,
              height: 64.h,
              width: 64.w,
              glassColor: const Color(0xffB1FFBC).withValues(
                alpha: 0.06,
              ),
              child: Center(
                child: icon.workClose.svg(
                  width: 24.w,
                  height: 24.h,
                  color: color.button.bgSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
