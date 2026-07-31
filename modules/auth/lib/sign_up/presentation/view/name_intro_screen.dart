import 'dart:async';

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
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) widget.router.navigateToNameField(context);
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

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
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        locale.signUp,
                        style: textStyle.heading.cDSBHead36.copyWith(
                          color: color.textColors.textBrand700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Divider(
                    height: 1.h,
                    color: color.progressColors.lineGrey400,
                    indent: 12.w,
                    endIndent: 12.w,
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 40.h,
                    ),
                    child: Hero(
                      tag: 'aiPetal',
                      child: image.newAiPetal.image(width: 200, height: 200),
                    ),
                  ),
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
                          style: textStyle.heading.cDSBHead48.copyWith(
                            color: color.textColors.textBrand900,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                  AnimatedDotsBuilder(
                    symbol: '?',
                    builder: (context, questions) {
                      return RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '${locale.notNameAskName}, ',
                              style: textStyle.heading.cDRHead36.copyWith(
                                color: color.textColors.textBrand900,
                                fontSize: 34.sp
                              ),
                            ),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.bottom,
                              child: image.icJhon.image(
                                width: 38.w,
                                height: 38.h,
                              ),
                            ),
                            TextSpan(
                              text: '${locale.letMeKnowYourName} ',
                              style: textStyle.heading.cDSBHead36.copyWith(
                                color: color.textColors.textBrand900,
                                fontSize: 34.sp
                              ),
                            ),
                            TextSpan(
                              text: '${locale.orAreYou}$questions',
                              style: textStyle.heading.cDRHead36.copyWith(
                                color: color.textColors.textBrand900,
                                fontSize: 34.sp
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      );
                    },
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
