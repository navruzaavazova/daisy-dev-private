import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.router,
  });
  final SignInRouter router;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final assets = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.responsive(
              29,
            ),
            horizontal: context.responsive(
              24,
            ),
          ),
          child: Column(
            children: [
              assets.happyMainIcon.svg(),
              Padding(
                padding: EdgeInsets.only(
                  top: context.responsive(
                    30,
                  ),
                ),
                child: AuthTitleText(
                  title: locale.welcomeBack,
                  subtitle: locale.enterYourEmail,
                ),
              ),
              SignInTextForm(
                emailController: emailController,
                passwordController: passwordController,
              ),
              UnderlineText(
                underlined: locale.forgotPassword,
                textStyle: textStyle.body.rBody14,
                underlineOnLeft: false,
                onTap: () {},
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: context.responsive(
                    24,
                  ),
                ),
                child: CustomButton(
                  onPressed: () {},
                  borderRadius: context.responsive(28),
                  buttonColor: color.button.bgPrimary,
                  height: context.responsive(40),
                  width: double.infinity,
                  child: Text(
                    locale.signIn,
                    style: textStyle.body.mBody14.copyWith(
                      color: color.textColors.textWarmBlack,
                    ),
                  ),
                ),
              ),
              PlatformsForm(
                appleFunc: () {},
                googleFunc: () {},
              ),
              UnderlineText(
                underlined: locale.signUp,
                plain: locale.dontHaveAccount,
                textStyle: textStyle.body.rBody14,
                underlineOnLeft: false,
                onTap: () => widget.router.navigateToSignUp(
                  context,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
