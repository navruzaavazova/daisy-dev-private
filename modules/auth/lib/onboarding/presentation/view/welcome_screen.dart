import 'dart:ui';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.router,
  });

  final WelcomeScreenRouter router;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final icon = Assets.icons;
    final locale = context.appLocale;
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  Colors.transparent,
                ],
                begin: Alignment.topLeft,
                end: Alignment.center,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Assets.images.grassImage.image(fit: BoxFit.cover),
        ),
        Positioned.fill(
          child: Assets.images.background.image(fit: BoxFit.cover),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                top: 48.h,
                right: 22.w,
                left: 22.w,
              ),
              child: Column(
                children: [
                  icon.icDaisyHappy.svg(
                    width: 245.w,
                    height: 250.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                      bottom: 36.h,
                    ),
                    child: Column(
                      children: [
                        Text(
                          locale.welcomeToDaisy,
                          style: textStyle.heading.cDLHead48.copyWith(
                            color: Color(0xff08121E),
                          ),
                        ),
                        Text(
                          locale.daisy,
                          style: textStyle.heading.cDSBHead48.copyWith(
                            color: Color(0xff08121E),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    locale.friendlyFace,
                    style: textStyle.body.gRBody20.copyWith(
                      color: colors.daisyWareframeColors.black.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                  Text(
                    locale.alwaysKind,
                    style: textStyle.body.gRBody20.copyWith(
                      color: colors.daisyWareframeColors.black.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(bottom: 24.h),
                    child: CustomPaint(
                      painter: GradientBorderPainter(
                        borderRadius: 40.r,
                        strokeWidth: 1.5,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          stops: const [0.0, 0.15, 0.5, 0.85, 1.0],
                          colors: [
                            Colors.white.withValues(alpha: 0.9),
                            Colors.green.withValues(alpha: 0.1),
                            Colors.green.withValues(alpha: 0.1),
                            Colors.green.withValues(alpha: 0.1),
                            Colors.white.withValues(alpha: 0.9),
                          ],
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40.r),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
                            color: Colors.black.withValues(alpha: 0.08),
                            child: GestureDetector(
                              onTap: () => router.navigateToVideo(context),
                              child: SizedBox(
                                height: 71.h,
                                width: double.infinity,
                                child: Center(
                                  child: Text(
                                    locale.tContinue,
                                    style: textStyle.heading.pMHead20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
