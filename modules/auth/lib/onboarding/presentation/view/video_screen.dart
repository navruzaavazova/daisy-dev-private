import 'dart:ui';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class VideoScreen extends StatelessWidget {
  const VideoScreen({
    super.key,
    required this.router,
  });

  final VideoScreenRouter router;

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
        Positioned.fill(
          child: Assets.images.lifeBackground.image(fit: BoxFit.cover),
        ),
        Positioned.fill(
          child: Assets.images.background
              .image(fit: BoxFit.cover, opacity: AlwaysStoppedAnimation(0.8)),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                top: 34.h,
                right: 30.w,
                left: 30.w,
              ),
              child: Column(
                children: [

                     Padding(
                       padding: EdgeInsets.only(bottom: 12.h),
                       child: Text(
                         locale.thePhilosophyOfLife,
                         style: textStyle.heading.cDSMHead30.copyWith(
                           color: Color(0xff08121E),
                         ),
                       ),
                     ),
                     Text(
                       locale.videoPlaysInBackgroundExplainingDaisy,
                       style: textStyle.body.sfRBody16.copyWith(
                         color: Color(0xff08121E),
                       ),
                       textAlign: TextAlign.center,
                     ),

                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(bottom: 24.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        icon.pause.svg(width: 24.w, height: 24.h),
                        CustomPaint(
                          painter: GradientBorderPainter(
                            borderRadius: 40.r,
                            strokeWidth: 3,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              stops: const [0.0, 0.5, 1.0],
                              colors: [
                                Colors.white,
                                Colors.green.withValues(alpha: 0.1),
                                Colors.white,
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
                                  onTap: () => router.navigateToList(context),
                                  child: SizedBox(
                                    height: 58.h,
                                    width: 105.w,
                                    child: Center(
                                      child: icon.pause.svg(width: 24.w, height: 24.h),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(onTap: () => router.navigateToList(context), child: Text(locale.skip, style: textStyle.body.pRBody16.copyWith(color: colors.textColors.textWhite),))
                      ],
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
