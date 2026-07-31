import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WelcomeUserScreen extends StatefulWidget {
  const WelcomeUserScreen({
    super.key,
    required this.router,
    required this.userName,
  });

  final WelcomeUserRouter router;
  final String userName;

  @override
  State<WelcomeUserScreen> createState() => _WelcomeUserScreenState();
}

class _WelcomeUserScreenState extends State<WelcomeUserScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 6), () {
      // ignore: use_build_context_synchronously
      widget.router.navigateToOnboardingVoice(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(height: 40.h),
                  Text(
                    locale.welcome,
                    textAlign: TextAlign.center,
                    style: textStyle.heading.cDRHead36.copyWith(
                      color: color.textColors.textBrand900,
                    ),
                  ),
                  Text(
                    widget.userName,
                    textAlign: TextAlign.center,
                    style: textStyle.heading.cDSBHead36.copyWith(
                      color: color.textColors.textBrand900,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                    ),
                    child: Text(
                      locale.daysOnEarth,
                      textAlign: TextAlign.center,
                      style: textStyle.body.gRBody20.copyWith(
                          color: color.textColors.textGrey700, fontSize: 24.sp),
                    ),
                  ),
                  Spacer(),
                  Hero(
                    tag: 'aiPetal',
                    child: image.newAiPetal.image(
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 350.h,
                    ),
                  ),
                  Spacer(),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
