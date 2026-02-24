import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: colors.bgColors.bgWhite,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            top: 48.h,
            right: 22.w,
            left: 22.w,
          ),
          child: Column(
            children: [
              icon.onboardingFlowerIc.svg(
                width: 386,
                height: 386,
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: 20.h,
                  bottom: 36.h,
                ),
                child: Text(
                  locale.welcomeToDaisy,
                  style: textStyle.heading.pLHead56,
                ),
              ),
              Text(
                locale.aLifeCompanion,
                style: textStyle.heading.pLHead24,
              ),
              const Spacer(),
              CustomButton(
                /// TODO: implement onPressed
                onPressed: () {},
                borderRadius: 40.r,
                buttonColor: colors.button.bgSecondary,
                height: 58.h,
                width: double.infinity,
                enableShadow: true,
                child: Text(
                  locale.tContinue,
                  style: textStyle.heading.pMHead20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
