import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Two stages of the same intro scene: a purple "Welcome" beat that fades into
/// the green "Sign up" one while the petal keeps spinning in place.
enum _IntroPhase { welcome, signUp }

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
    required this.router,
  });

  final SignUpRouter router;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with SingleTickerProviderStateMixin {
  static const _welcomeDuration = Duration(milliseconds: 1500);
  static const _signUpDuration = Duration(seconds: 3);
  static const _fadeDuration = Duration(milliseconds: 400);

  late final AnimationController _rotationController;
  Timer? _phaseTimer;
  Timer? _navigationTimer;

  _IntroPhase _phase = _IntroPhase.welcome;

  bool get _isWelcome => _phase == _IntroPhase.welcome;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();

    _phaseTimer = Timer(_welcomeDuration, () {
      if (mounted) setState(() => _phase = _IntroPhase.signUp);
    });
    _navigationTimer = Timer(_welcomeDuration + _signUpDuration, () {
      if (mounted) widget.router.navigateToCreateAccount(context);
    });
  }

  @override
  void dispose() {
    _phaseTimer?.cancel();
    _navigationTimer?.cancel();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            spacing: 12.h,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: _fade(
                    Text(
                      _isWelcome ? locale.welcome : locale.signUp,
                      key: ValueKey(_phase),
                      style: textStyle.heading.cDSBHead36.copyWith(
                        color: color.textColors.textBrand700,
                      ),
                    ),
                  ),
                ),
              ),
              Divider(
                height: 1.h,
                color: color.progressColors.lineGrey400,
                indent: 12.w,
                endIndent: 12.w,
              ),
              Spacer(),
              Hero(
                tag: aiPetal,
                child: RotationTransition(
                  turns: _rotationController,
                  child: SizedBox(
                    width: 300,
                    height: 300,
                    child: _fade(
                      (_isWelcome ? image.aiPetalVelvet : image.newAiPetal).image(
                        key: ValueKey(_phase),
                        fit: BoxFit.cover,
                        width: 300,
                        height: 300,
                      ),
                    ),
                  ),
                ),
              ),
              Spacer(),
              _buildPhaseText(context),
              SizedBox(height: 12.h),
              _fade(
                AnimatedDotsText(
                  key: ValueKey(_phase),
                  text: _isWelcome ? locale.justAMin : locale.letsBegin,
                  style: textStyle.heading.cDRHead36.copyWith(
                    color: color.textColors.textGrey700,
                  ),
                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  /// The two phases have different line counts, so the block always reserves
  /// the height of the tallest one — otherwise the [Spacer]s above would drag
  /// the petal upwards on the phase switch.
  Widget _buildPhaseText(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;

    Text phaseText(_IntroPhase phase, {Key? key}) => Text(
          phase == _IntroPhase.welcome ? locale.weAreSettingThisUpForYou : locale.hereHelpNotice,
          key: key,
          textAlign: TextAlign.center,
          style: textStyle.heading.cDSBHead36.copyWith(
            color: color.textColors.textBrand900,
            fontSize: phase == _IntroPhase.welcome ? 34.sp : null,
          ),
        );

    return Stack(
      alignment: Alignment.center,
      children: [
        for (final phase in _IntroPhase.values)
          Visibility(
            visible: false,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: phaseText(phase),
          ),
        _fade(phaseText(_phase, key: ValueKey(_phase))),
      ],
    );
  }

  /// Cross-fades [child] whenever its [ValueKey] phase changes.
  Widget _fade(Widget child) => AnimatedSwitcher(
        duration: _fadeDuration,
        child: child,
      );
}
