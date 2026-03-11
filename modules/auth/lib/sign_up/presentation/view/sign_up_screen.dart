import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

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
  Phase _phase = Phase.loading;
  int _dotCount = 1;
  Timer? _dotsTimer;
  Timer? _phaseTimer;

  @override
  void initState() {
    super.initState();
    _dotsTimer = Timer.periodic(
      const Duration(milliseconds: 500),
      (_) {
        if (mounted) setState(() => _dotCount = (_dotCount % 3) + 1);
      },
    );
    _phaseTimer = Timer(const Duration(seconds: 3), _advanceToIntro);
  }

  void _advanceToIntro() {
    if (!mounted) return;
    _dotsTimer?.cancel();
    _dotsTimer = null;
    setState(() => _phase = Phase.intro);
    _phaseTimer = Timer(const Duration(milliseconds: 2500), _advanceToForm);
  }

  void _advanceToForm() {
    if (!mounted) return;
    setState(() => _phase = Phase.form);
  }

  @override
  void dispose() {
    _dotsTimer?.cancel();
    _phaseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;

    return Stack(
      children: [
        const ColoredBox(color: Colors.white, child: SizedBox.expand()),
        AnimatedOpacity(
          opacity: _phase == Phase.form ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 800),
          child: Assets.images.bgSignIn.image(
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: BlocConsumer<SignUpBloc, SignUpState>(
              listener: (context, state) {
                if (state.signUpStatus.isSuccess) {
                  widget.router.navigateToEmailSent(context);
                } else if (state.signUpStatus.isError) {
                  final err = state.error;
                  if (err is ServerFailure && err.statusCode == 502) {
                    showDialog(
                      context: context,
                      builder: (_) => ServerErrorDialog(
                        navigateToBack: () =>
                            widget.router.navigateToBack(context),
                      ),
                    );
                  }
                }
              },
              builder: (_, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16.h),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: Text(
                          _phase == Phase.loading
                              ? locale.welcome
                              : locale.signUp,
                          key: ValueKey(_phase),
                          style: textStyle.heading.cDSBHead36.copyWith(
                            color: color.textColors.textBrand700,
                          ),
                        ),
                      ),
                      const Divider(),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 700),
                                curve: Curves.easeInOut,
                                height: _phase == Phase.form ? 200.h : 300.h,
                                width: _phase == Phase.form ? 200.w : 300.w,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 700),
                                  child: _phase == Phase.loading
                                      ? Assets.images.aiPetalVelvet.image(
                                          key: const ValueKey(
                                              PetalVariant.purple),
                                          fit: BoxFit.cover,
                                        )
                                      : Assets.images.aiPetal.image(
                                          key: const ValueKey(
                                              PetalVariant.green),
                                          fit: BoxFit.cover,
                                        ),
                                ),
                              ),
                            ),
                            SizedBox(height: 20.h),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 500),
                              transitionBuilder: (child, anim) =>
                                  FadeTransition(opacity: anim, child: child),
                              child: switch (_phase) {
                                Phase.loading => _LoadingContent(
                                    key: const ValueKey(Phase.loading),
                                    dotCount: _dotCount,
                                  ),
                                Phase.intro => _IntroContent(
                                    key: const ValueKey(Phase.intro),
                                  ),
                                Phase.form => _FormContent(
                                    key: const ValueKey(Phase.form),
                                    isLoading: state.signUpStatus.isLoading,
                                    onEmail: () {},
                                    navigateToHome: () =>
                                        widget.router.navigateToMainScreen(
                                      context: context,
                                      skipVerify: false,
                                    ),
                                    navigateToBack: () =>
                                        widget.router.navigateToBack(context),
                                    onSignIn: () =>
                                        widget.router.navigateToBack(context),
                                  ),
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _LoadingContent extends StatelessWidget {
  const _LoadingContent({
    super.key,
    required this.dotCount,
  });

  final int dotCount;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Column(
      children: [
        Text(
          locale.weAreSettingThisUpForYou,
          textAlign: TextAlign.center,
          style: textStyle.heading.cDSBHead36
              .copyWith(color: color.textColors.textBrand900, fontSize: 34.sp),
        ),
        SizedBox(height: 12.h),
        Text(
          '${locale.justAMin}${'.' * dotCount}',
          style: textStyle.heading.cDRHead36.copyWith(
            color: color.textColors.textGrey700,
          ),
        ),
      ],
    );
  }
}

class _IntroContent extends StatelessWidget {
  const _IntroContent({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Column(
      children: [
        Text(
          locale.hereHelpNotice,
          textAlign: TextAlign.center,
          style: textStyle.heading.cDSBHead36.copyWith(
            color: color.textColors.textBrand900,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          '${locale.letsBegin}...',
          style: textStyle.heading.cDRHead36.copyWith(
            color: color.textColors.textGrey700,
          ),
        ),
      ],
    );
  }
}

class _FormContent extends StatelessWidget {
  const _FormContent({
    super.key,
    required this.isLoading,
    required this.onEmail,
    required this.navigateToHome,
    required this.navigateToBack,
    required this.onSignIn,
  });

  final bool isLoading;
  final VoidCallback onEmail;
  final VoidCallback navigateToHome;
  final VoidCallback navigateToBack;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final image = Assets.images;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        children: [
          Text(
            locale.createAccount,
            textAlign: TextAlign.center,
            style: textStyle.heading.cDSBHead36.copyWith(
              color: color.textColors.textBrand900,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            locale.signUpNow,
            textAlign: TextAlign.center,
            style: textStyle.body.gLBody18.copyWith(
              color: color.textColors.textStaticBlack,
            ),
          ),
          SizedBox(height: 28.h),
          CustomButton(
            onPressed: onEmail,
            borderRadius: 40.r,
            buttonColor: color.button.bgSecondary,
            height: 65.h,
            width: double.infinity,
            isLoading: isLoading,
            child: Text(
              locale.contueWithEmail,
              style: textStyle.body.gMBody16.copyWith(
                color: color.textColors.textGrey900,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Expanded(
                  child: image.dividerLeft.image(
                width: double.infinity,
                height: 1.h,
              )),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Text(
                  'Or',
                  style: textStyle.body.oRBody12
                      .copyWith(color: color.textColors.textStrong950),
                ),
              ),
              Expanded(
                  child: image.dividerRight.image(
                width: double.infinity,
                height: 1.h,
              )),
            ],
          ),
          SizedBox(height: 16.h),
          PlatformsForm(
            navigateToHome: navigateToHome,
            navigateToBack: navigateToBack,
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${locale.alreadyHaveAccount} ',
                style: textStyle.body.sfMBody14.copyWith(
                  color: color.textColors.textSoft400,
                ),
              ),
              GestureDetector(
                onTap: onSignIn,
                child: Text(
                  locale.signIn,
                  style: textStyle.body.gSBBody14
                      .copyWith(color: color.textColors.textBrand900),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
