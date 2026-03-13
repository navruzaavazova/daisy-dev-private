import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class NameIntroScreen extends StatefulWidget {
  const NameIntroScreen({
    super.key,
    required this.router,
  });

  final NameIntroRouter router;

  @override
  State<NameIntroScreen> createState() => _NameIntroScreenState();
}

class _NameIntroScreenState extends State<NameIntroScreen> {
  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  image.icJhon.image(width: 200.w, height: 200.h),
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
                          text: 'John!',
                          style: textStyle.heading.cDLHead48.copyWith(
                            color: color.textColors.textBrand900,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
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
                  Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
