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
          padding: EdgeInsets.symmetric(vertical: 29.h, horizontal: 24.h),
          child: BlocBuilder<SignInBloc, SignInState>(builder: (_, state) {
            final isLoading = state.signInStatus.isLoading;
            final isGoogleLoading = state.googleIdTokenStatus.isLoading;
            final signInBloc = context.read<SignInBloc>();
            return Column(
              children: [
                assets.happyMainIcon.svg(),
                Padding(
                  padding: EdgeInsets.only(top: 30.h),
                  child: AuthTitleText(
                    title: locale.welcomeBack,
                    subtitle: locale.enterYourCredential,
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
                  padding: EdgeInsets.only(top: 24.h),
                  child: CustomButton(
                    onPressed: isLoading
                        ? null
                        : () => context.read<SignInBloc>().add(
                              SetSignInEvent(
                                email: emailController.text,
                                password: passwordController.text,
                              ),
                            ),
                    borderRadius: 28.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    child: isLoading
                        ? SizedBox(
                            height: 20.h,
                            width: 20.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                color.button.bgSecondary,
                              ),
                            ),
                          )
                        : Text(
                            locale.signIn,
                            style: textStyle.body.mBody14.copyWith(
                              color: color.textColors.textWarmBlack,
                            ),
                          ),
                  ),
                ),
                PlatformsForm(
                  appleFunc: () {},
                  googleFunc: isGoogleLoading
                      ? null
                      : () async {
                          if (context.mounted) {
                            signInBloc.add(GetGoogleTokenIdEvent());
                          }
                        },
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
            );
          }),
        ),
      ),
    );
  }
}
