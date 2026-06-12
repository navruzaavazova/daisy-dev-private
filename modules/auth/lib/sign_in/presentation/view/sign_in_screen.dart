import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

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
  void initState() {
    super.initState();
    emailController.addListener(_onTextChanged);
    passwordController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    emailController.removeListener(_onTextChanged);
    passwordController.removeListener(_onTextChanged);
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final image = Assets.images;
    return Scaffold(
      backgroundColor: Color(0xffF5F4F9),
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(
              fit: BoxFit.cover,
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.h,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: BlocConsumer<SignInBloc, SignInState>(
                    listener: (context, state) {
                      if (state.signInStatus.isError) {
                        final serverError = state.error;
                        if (serverError is ServerFailure &&
                            serverError.statusCode == 502) {
                          showDialog(
                            context: context,
                            builder: (context) => ServerErrorDialog(
                              navigateToBack: () =>
                                  widget.router.navigateToBack(context),
                            ),
                          );
                        }
                      }
                      if (state.signInStatus.isSuccess) {
                        showDialog(
                          context: context,
                          builder: (context) => WelcomeBackAlert(
                            goHome: () => widget.router.navigateToMainScreen(
                              context: context,
                              skipVerify: true,
                            ),
                          ),
                        );
                      }
                    },
                    builder: (_, state) {
                      final isLoading = state.signInStatus.isLoading;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 40.h),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              locale.login,
                              style: textStyle.heading.cDSBHead48.copyWith(
                                color: color.textColors.textBrand700,
                                fontSize: 36.sp,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 10.h, top: 10.h),
                            child: SingleLine(
                              color: color.daisyWareframeColors.lightGrey,
                              height: 1.h,
                              width: double.infinity,
                            ),
                          ),
                          image.aiPetal.image(
                            width: 200.w,
                            height: 200.h,
                          ),
                          Text(
                            locale.loginToDaisy,
                            style: textStyle.heading.cDSBHead48.copyWith(
                              color: color.textColors.textBrand900,
                              fontSize: 36.sp,
                            ),
                          ),
                          Text(
                            locale.signInOurApplication,
                            style: textStyle.body.gLBody18.copyWith(
                              color: color.textColors.textStaticBlack,
                            ),
                          ),
                          SignInTextForm(
                            emailController: emailController,
                            passwordController: passwordController,
                            state: state,
                            onChanged: (value) => context
                                .read<SignInBloc>()
                                .add(SignInResetEvent()),
                            message: state.message,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: UnderlineText(
                              underlined: '',
                              plain: locale.forgotPassword,
                              textStyle: textStyle.body.rBody14,
                              underlineOnLeft: false,
                              onTap: () => widget.router
                                  .navigateToForgotPassword(context),
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          GlowingButton(
                            onPressed: () =>
                                widget.router.navigateToSignUp(context),
                            borderRadius: 40.r,
                            borderColor: color.button.bgSecondary,
                            glassColor: Colors.white.withValues(alpha: 0.08),
                            height: 71.h,
                            width: double.infinity,
                            child: Center(
                              child: Text(
                                locale.signUp,
                                style: textStyle.body.pMBody20.copyWith(
                                  color: const Color(0xFF0C1B2C),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          CustomButton(
                            onPressed: () {
                              context.read<SignInBloc>().add(
                                    SetSignInEvent(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    ),
                                  );
                            },
                            isLoading: isLoading,
                            borderRadius: 40.r,
                            buttonColor: color.button.bgDark200,
                            height: 71.h,
                            width: double.infinity,
                            child: Text(
                              locale.login,
                              style: textStyle.body.pMBody20.copyWith(
                                color: color.textColors.textWhite,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
