import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart' show CategoryId;
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class AIQuicker extends StatelessWidget {
  const AIQuicker({
    super.key,
    required this.goBack,
    required this.goVoice,
    required this.goCategory,
    required this.goHealth,
    required this.goFinance,
  });
  final VoidCallback goBack;
  final VoidCallback goVoice;
  final VoidCallback goHealth;
  final VoidCallback goFinance;

  final void Function(CategoryId category) goCategory;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.mainLocale;
    final icon = Assets.icons;
    final image = Assets.images;

    return Material(
      color: color.colorTransparent.transparent,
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
              onPressed: goFinance,
              title: locale.finance,
              image: image.financeDark,
            ),
            QuickerButton(
              onPressed: () => goCategory(CategoryId.social),
              title: locale.family,
              image: image.familyDark,
            ),
            QuickerButton(
              onPressed: goHealth,
              title: locale.health,
              image: image.heartDark,
            ),
            QuickerButton(
              onPressed: () => goCategory(CategoryId.tasks),
              title: locale.work,
              image: image.workDark,
            ),
            QuickerButton(
              onPressed: () => goCategory(CategoryId.relax),
              title: locale.relax,
              image: image.relaxDark,
            ),
            GlowingButton(
              onPressed: goBack,
              borderRadius: 40.r,
              height: 64.h,
              width: 64.w,
              borderColor: color.button.bgSecondary.withValues(alpha: 0.3),
              glassColor: const Color(0xffB1FFBC).withValues(
                alpha: 0.3,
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
