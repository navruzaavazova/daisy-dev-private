import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({
    super.key,
    required this.router,
  });

  final StartScreenRouter router;

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  void initState() {
    super.initState();
  }

  void navigateToSignUp() {
    widget.router.navigateToSignUp(context);
  }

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
              horizontal: context.responsive(
                24,
              ),
              vertical: context.responsive(56)),
          child: Column(
            spacing: 24,
            children: [
              asset.happyMainIcon.svg(height: 140, width: 138),
              SizedBox(
                height: 16,
              ),
              Text(
                'Let\’s\nget started',
                style: textStyle.heading.sbHead40,
                textAlign: TextAlign.center,
              ),
              Text(
                'Everything start from here',
                style: textStyle.body.rBody12,
                textAlign: TextAlign.center,
              ),
              CustomButton(
                onPressed: () => widget.router.navigateToSignIn(context),
                borderRadius: 28,
                buttonColor: color.button.bgSecondary,
                height: context.responsive(40),
                width: double.infinity,
                child: Center(
                  child: Text(
                    'Sign in',
                    style: textStyle.body.sbBody14.copyWith(
                      color: color.textColors.textWarmBlack,
                    ),
                  ),
                ),
              ),
              CustomButton(
                onPressed: navigateToSignUp,
                borderRadius: 28,
                buttonColor: color.button.bgPrimary,
                height: context.responsive(40),
                width: double.infinity,
                child: Center(
                  child: Text(
                    'Sign up',
                    style: textStyle.body.sbBody14.copyWith(
                      color: color.textColors.textWarmBlack,
                    ),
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
