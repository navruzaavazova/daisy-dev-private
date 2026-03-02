import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

enum _SignUpStep { initial, email, nameGreeting, nameQuestion, nameInput }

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

  _SignUpStep _step = _SignUpStep.initial;
  String _userName = '';
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _proceedFromEmail() {
    final email = emailController.text.trim();
    setState(() {
      _userName = email.isNotEmpty ? email.split('@').first : '';
      _step = _SignUpStep.nameGreeting;
    });
    _timer = Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;
      setState(() => _step = _SignUpStep.nameQuestion);
      _timer = Timer(const Duration(milliseconds: 1500), () {
        if (!mounted) return;
        setState(() => _step = _SignUpStep.nameInput);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final icon = Assets.icons;

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final inputBottom = keyboardHeight > 0
        ? keyboardHeight + 16.h
        : 58.h + 20.h + 16.h;

    final bool isNameStep = _step == _SignUpStep.nameGreeting ||
        _step == _SignUpStep.nameQuestion ||
        _step == _SignUpStep.nameInput;
    final bool smallIcon =
        _step == _SignUpStep.email || _step == _SignUpStep.nameInput;
    final bool showInput =
        _step == _SignUpStep.email || _step == _SignUpStep.nameInput;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<SignUpBloc, SignUpState>(
          listener: (context, state) {
            if (state.signUpStatus.isSuccess) {
              widget.router.navigateToEmailSent(context);
            } else if (state.signUpStatus.isError) {
              final serverError = state.error;
              if (serverError is ServerFailure &&
                  serverError.statusCode == 502) {
                showDialog(
                  context: context,
                  builder: (context) => ServerErrorDialog(
                    navigateToBack: () => widget.router.navigateToBack(context),
                  ),
                );
              }
            }
          },
          builder: (_, state) {
            final isLoading = state.signUpStatus.isLoading;

            Widget buildNotNameMessage() {
              final fullText = locale.notNameAskName(
                _userName.isNotEmpty ? 'John Doe' : 'John Doe',
              );
              const boldSuffix = ' Or are you?';
              final splitIdx = fullText.lastIndexOf(boldSuffix);
              final before =
                  splitIdx >= 0 ? fullText.substring(0, splitIdx) : fullText;
              return RichText(
                text: TextSpan(
                  style: textStyle.body.pLBody26.copyWith(color: Colors.black),
                  children: [
                    TextSpan(text: before),
                    TextSpan(
                      text: boldSuffix.trim(),
                      style: textStyle.body.pLBody26.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }

            return Stack(
              children: [
                // ── top content ─────────────────────────────────────────────
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // heading: fades between "Hi there / Daisy." and "Hey, name"
                      AnimatedCrossFade(
                        duration: const Duration(milliseconds: 300),
                        crossFadeState: isNameStep
                            ? CrossFadeState.showSecond
                            : CrossFadeState.showFirst,
                        firstChild: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Hi there, I\'m ',
                                style: textStyle.heading.pLHead56),
                            Text('Daisy.',
                                style: textStyle.heading.pMHead56),
                          ],
                        ),
                        secondChild: Text(
                          '${locale.hey} Jhon',
                          style: textStyle.heading.pLHead56,
                        ),
                      ),

                      // icon — shrinks in email & nameInput steps
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOut,
                        height: smallIcon ? 130.h : 278.h,
                        child: Center(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeInOut,
                            height: smallIcon ? 140.h : 230.h,
                            width: smallIcon ? 110.w : 205.w,
                            child: icon.onboardingFlowerIc.svg(
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),

                      // initial: 3 buttons
                      if (_step == _SignUpStep.initial) ...[
                        CustomButton(
                          onPressed: () =>
                              setState(() => _step = _SignUpStep.email),
                          borderRadius: 40.r,
                          buttonColor: color.button.bgSecondary,
                          height: 58.h,
                          width: double.infinity,
                          enableShadow: true,
                          isLoading: isLoading,
                          child: Text(locale.signUp,
                              style: textStyle.body.pRBody20),
                        ),
                        SizedBox(height: 20.h),
                        CustomButton(
                          onPressed: () =>
                              widget.router.navigateToEmailSent(context),
                          borderRadius: 40.r,
                          buttonColor: color.button.bgSecondary,
                          height: 58.h,
                          width: double.infinity,
                          enableShadow: true,
                          isLoading: isLoading,
                          child: Text(locale.continueGoogle,
                              style: textStyle.body.pRBody20),
                        ),
                        SizedBox(height: 20.h),
                        CustomButton(
                          onPressed: () =>
                              widget.router.navigateToEmailSent(context),
                          borderRadius: 40.r,
                          buttonColor: color.button.bgSecondary,
                          height: 58.h,
                          width: double.infinity,
                          enableShadow: true,
                          isLoading: isLoading,
                          child: Text(locale.continueApple,
                              style: textStyle.body.pRBody20),
                        ),
                      ],

                      // email: prompt text
                      if (_step == _SignUpStep.email)
                        Padding(
                          padding: EdgeInsets.only(top: 16.h),
                          child: Text(locale.pleaseSayOrEnterEmail,
                              style: textStyle.body.pLBody26),
                        ),

                      // name greeting: first AI message
                      if (_step == _SignUpStep.nameGreeting ||
                          _step == _SignUpStep.nameQuestion) ...[
                        buildNotNameMessage(),
                        // second message fades in
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: _step == _SignUpStep.nameQuestion
                              ? Padding(
                                  key: const ValueKey('msg2'),
                                  padding: EdgeInsets.only(top: 20.h),
                                  child: Text(locale.firstNameIsFine,
                                      style: textStyle.body.pLBody26),
                                )
                              : SizedBox.shrink(key: const ValueKey('empty')),
                        ),
                      ],

                      // name input: only second message shown
                      if (_step == _SignUpStep.nameInput)
                        Padding(
                          padding: EdgeInsets.only(top: 16.h),
                          child: Text(locale.firstNameIsFine,
                              style: textStyle.body.pLBody26),
                        ),
                    ],
                  ),
                ),

                // ── floating input field ─────────────────────────────────────
                if (showInput) ...[
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    left: 24.w,
                    right: 24.w,
                    bottom: inputBottom,
                    child: CustomInputField(
                      controller: _step == _SignUpStep.email
                          ? emailController
                          : nameController,
                      hintText: locale.writeHereOptional,
                      bgColor: Colors.white,
                      textStyle: textStyle.body.sfRBody17,
                      hintTextStyle: textStyle.body.sfRBody17.copyWith(
                        color: color.textColors.textHintOldSilver,
                      ),
                      defaultBorderColor: color.daisyWareframeColors.lightGrey,
                      cursorColor: color.daisyWareframeColors.lightGrey,
                      height: 50.h,
                    ),
                  ),

                  // ── Proceed: fixed at bottom, never moves ────────────────
                  Positioned(
                    left: 24.w,
                    right: 24.w,
                    bottom: 20.h,
                    child: CustomButton(
                      onPressed: _step == _SignUpStep.email
                          ? _proceedFromEmail
                          : () => widget.router.navigateToEmailSent(context),
                      borderRadius: 40.r,
                      buttonColor: color.button.bgSecondary,
                      height: 58.h,
                      width: double.infinity,
                      enableShadow: true,
                      isLoading: isLoading,
                      child: Text(locale.proceed,
                          style: emailController.text.isNotEmpty  ? textStyle.body.pRBody20 : textStyle.body.pRBody20.copyWith(color: color.textColors.textHintOldSilver)),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
