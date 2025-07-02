import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({
    super.key,
    required this.router,
  });

  final StartScreenRouter router;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 56.h,
          ),
          child: Column(
            spacing: 24.h,
            children: [
              asset.happyMainIcon.svg(
                height: 140.h,
                width: 138.w,
              ),
              SizedBox(
                height: 16.h,
              ),
              Text(
                'Let’s\nget started',
                style: textStyle.heading.sbHead40,
                textAlign: TextAlign.center,
              ),
              Text(
                'Everything start from here',
                style: textStyle.body.rBody12,
                textAlign: TextAlign.center,
              ),
              CustomButton(
                onPressed: () => router.navigateToSignIn(
                  context,
                ),
                borderRadius: 28.r,
                buttonColor: color.button.bgSecondary,
                height: 40.h,
                width: double.infinity,
                child: Text(
                  'Sign in',
                  style: textStyle.body.sbBody14.copyWith(
                    color: color.textColors.textWarmBlack,
                  ),
                ),
              ),
              CustomButton(
                onPressed: () => router.navigateToSignUp(
                  context,
                ),
                borderRadius: 28.r,
                buttonColor: color.button.bgPrimary,
                height: 40.h,
                width: double.infinity,
                child: Text(
                  'Sign up',
                  style: textStyle.body.sbBody14.copyWith(
                    color: color.textColors.textWarmBlack,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
