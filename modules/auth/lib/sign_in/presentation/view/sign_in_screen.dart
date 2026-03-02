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
    final isDisabled =
        emailController.text.isEmpty || passwordController.text.isEmpty;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final image = Assets.images;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: image.bgSignUp.provider(),
          fit: BoxFit.cover,
        ),
      ),
    child: Scaffold(
      backgroundColor: Color(0xffF5F4F9),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: 25.h,
            horizontal: 20.h,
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
              } else if (state.signInStatus.isSuccess) {
                widget.router
                    .navigateToMainScreen(context: context, skipVerify: true);
              }
            },
            builder: (_, state) {
              final isLoading = state.signInStatus.isLoading;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.loginToDaisy,
                    style: textStyle.body.pMBody20,
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 30.h, top: 18.h),
                    child: SingleLine(
                      color: color.daisyWareframeColors.lightGrey,
                      height: 1.h,
                      width: double.infinity,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 20.h),
                    child: SignInTextForm(
                      emailController: emailController,
                      passwordController: passwordController,
                      state: state,
                      onChanged: (value) =>
                          context.read<SignInBloc>().add(SignInResetEvent()),
                      email: state.email?.isNotEmpty == true
                          ? state.email!.first
                          : null,
                      password: state.password?.isNotEmpty == true
                          ? state.password!.first
                          : null,
                      nonField: state.nonFieldErrors?.isNotEmpty == true
                          ? state.nonFieldErrors!.first
                          : null,
                    ),
                  ),
                  CustomButton(
                    onPressed: () => context.read<SignInBloc>().add(
                          SetSignInEvent(
                            email: emailController.text,
                            password: passwordController.text,
                          ),
                        ),
                    isLoading: isLoading,
                    state: isDisabled
                        ? ButtonState.disabled
                        : ButtonState.enabled,
                    borderRadius: 12.r,
                    buttonColor: isDisabled? color.daisyWareframeColors.lightGrey: color.daisyWareframeColors.black,
                    height: 50.h,
                    width: double.infinity,
                    child: Text(
                      locale.loginToDaisy,
                      style: textStyle.body.sfRBody17.copyWith(
                        color: isDisabled
                            ? color.textColors.textHintOldSilver
                            : color.textColors.textWhite,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 19.h,
                    ),
                    child: Center(
                      child: UnderlineText(
                        underlined: '',
                        plain: locale.forgotPassword,
                        textStyle: textStyle.body.rBody14,
                        underlineOnLeft: false,
                        onTap: () =>
                            widget.router.navigateToForgotPassword(context),
                      ),
                    ),
                  ),
                  PlatformsForm(
                    navigateToHome: () => widget.router.navigateToMainScreen(
                        context: context, skipVerify: true),
                    navigateToBack: () => widget.router.navigateToBack(context),
                  ),
                  Center(
                    child: UnderlineText(
                      underlined: locale.signUp,
                      plain: locale.dontHaveAccount,
                      textStyle: textStyle.body.rBody14,
                      underlineOnLeft: false,
                      onTap: () => widget.router.navigateToSignUp(context),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ));
  }
}
