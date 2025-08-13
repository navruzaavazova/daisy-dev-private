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
    final locale = context.appLocale;
    String? nameError;
    String? emailError;
    String? passwordError;
    String? confirmPasswordError;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
        ),
        child: SafeArea(
          child:
              BlocConsumer<SignUpBloc, SignUpState>(listener: (context, state) {
            if (state.signUpStatus.isSuccess) {
              widget.router.navigateToEmailSent(context);
            } else if (state.signUpStatus.isError) {
              nameError = state.name?.first;
              emailError = state.email?.first;
              passwordError = state.password?.first;
              confirmPasswordError = state.confirmPassword?.first;
              if (state.error?.message == locale.serverError) {
                showDialog(
                  context: context,
                  builder: (context) => ServerErrorDialog(
                    navigateToBack: () => widget.router.navigateToBack(context),
                  ),
                );
              }
            }
          }, builder: (_, state) {
            final isLoading = state.signUpStatus.isLoading;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AuthTitleText(
                  title: locale.createAccount,
                  subtitle: locale.signUpToGetStart,
                ),
                SignUpTextForm(
                  nameController: nameController,
                  emailController: emailController,
                  passwordController: passwordController,
                  confirmPasswordController: confirmPasswordController,
                  nameError: nameError,
                  emailError: emailError,
                  passwordError: passwordError,
                  confirmPasswordError: confirmPasswordError,
                  onChanged: (value) => context.read<SignUpBloc>().add(
                        SignUpResetEvent(),
                      ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 24.h),
                  child: CustomButton(
                    onPressed: () => context.read<SignUpBloc>().add(
                          SetSignUpEvent(
                            firstName: nameController.text,
                            email: emailController.text,
                            password: passwordController.text,
                            confirmPassword: confirmPasswordController.text,
                          ),
                        ),
                    borderRadius: 28.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    isLoading: isLoading,
                    child: Text(
                      locale.signUp,
                      style: textStyle.body.mBody14.copyWith(
                        color: color.textColors.textWarmBlack,
                      ),
                    ),
                  ),
                ),
                PlatformsForm(
                  navigateToHome: () =>
                      widget.router.navigateToMainScreen(context),
                  navigateToBack: () => widget.router.navigateToBack(context),
                ),
                UnderlineText(
                  underlined: locale.logIn,
                  plain: locale.alreadyMember,
                  textStyle: textStyle.body.rBody14,
                  underlineOnLeft: false,
                  onTap: () => widget.router.navigateToSignIn(context),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
