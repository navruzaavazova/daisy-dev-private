import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class NameFieldIntroContent extends StatelessWidget {
  const NameFieldIntroContent({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${locale.hey} ',
                style: textStyle.heading.cDLHead48.copyWith(
                  color: color.textColors.textBrand900,
                ),
              ),
              TextSpan(
                text: 'there!',
                style: textStyle.heading.cDLHead48.copyWith(
                  color: color.textColors.textBrand900,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 24.h),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${locale.notNameAskName}, ',
                style: textStyle.heading.cDRHead36.copyWith(
                  color: color.textColors.textBrand900,
                ),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: image.icJhon.image(
                  width: 38.w,
                  height: 38.h,
                ),
              ),
              TextSpan(
                text: '${locale.letMeKnowYourName} ',
                style: textStyle.heading.cDSBHead36.copyWith(
                  color: color.textColors.textBrand900,
                ),
              ),
              TextSpan(
                text: locale.orAreYou,
                style: textStyle.heading.cDRHead36.copyWith(
                  color: color.textColors.textBrand900,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
