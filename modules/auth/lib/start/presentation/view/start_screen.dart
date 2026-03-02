
import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({
    super.key,
    required this.router,
  });

  final StartScreenRouter router;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 28.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  bottom: 15.h,
                ),
                child: Text(
                  locale.loginOrSignup,
                  style: textStyle.body.pMBody20,
                ),
              ),
              SingleLine(
                color: color.daisyWareframeColors.lightGrey,
                height: 1.h,
                width: double.infinity,
              ),
              Spacer(),
              Center(
                child: CustomButton(
                  onPressed: () => router.navigateToSignIn(
                    context,
                  ),
                  enableShadow: true,
                  borderRadius: 40.r,
                  buttonColor: color.button.bgSecondary,
                  height: 58.h,
                  width: double.infinity,
                  child: Text(locale.existingUserLogin,
                      style: textStyle.body.pRBody20),
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
              CustomButton(
                onPressed: () => router.navigateToWelcome(context),
                enableShadow: true,
                borderRadius: 40.r,
                buttonColor: color.button.bgSecondary,
                height: 58.h,
                width: double.infinity,
                child:
                    Text(locale.newUserSignup, style: textStyle.body.pRBody20),
              ),
               SizedBox(
                height: 15.h,
              ),
              CustomButton(
                onPressed: () => router.navigateToHome(context),
                enableShadow: true,
                borderRadius: 40.r,
                buttonColor: color.button.bgSecondary,
                height: 58.h,
                width: double.infinity,
                child:
                    Text("Go to Home", style: textStyle.body.pRBody20),
              ),


              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
