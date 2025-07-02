import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
    required this.router,
  });
  final SignUpRouter router;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.responsive(24),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AuthTitleText(
                title: "Create account",
                subtitle: "Sign up to get started!",
              ),
              SignUpTextForm(
                nameController: nameController,
                emailController: emailController,
                passwordController: passwordController,
                confirmPasswordController: confirmPasswordController,
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: context.responsive(
                    36,
                  ),
                ),
                child: CustomButton(
                  onPressed: () {},
                  borderRadius: context.responsive(28),
                  buttonColor: color.button.bgPrimary,
                  height: context.responsive(40),
                  width: double.infinity,
                  child: Text(
                    'Sign up',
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
                underlined: "Log in",
                plain: "Already member?",
                textStyle: textStyle.body.rBody14,
                underlineOnLeft: false,
                onTap: () => widget.router.navigateToSignIn(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
