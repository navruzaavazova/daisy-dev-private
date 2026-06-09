import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class WelcomeHealthScreen extends StatelessWidget {
  const WelcomeHealthScreen({
    required this.back,
    required this.toHealthConnection,
    super.key,
  });
  final VoidCallback back;
  final VoidCallback toHealthConnection;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      body: Stack(
        children: [
          Positioned(
            bottom: 15,
            top: -5,
            right: -5,
            left: 0,
            child: image.bgLeftEllipse.image(
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                MainTopBar(
                  onBackPressed: back,
                  title: locale.health,
                  icon: Padding(
                    padding: EdgeInsets.all(
                      17,
                    ),
                    child: icon.workNotificationRed.svg(
                      width: 18.w,
                      height: 18.h,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 25.h),
                    child: Column(
                      spacing: 25.h,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        image.welcomeHealth.image(
                          fit: BoxFit.cover,
                          width: 240.w,
                          height: 240.h,
                        ),
                        Text(
                          locale.welcomeToHealth,
                          style: textStyle.body.cDSBBody24,
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          locale.daisyHealthHelp,
                          style: textStyle.body.sfRBody18.copyWith(
                            color: color.textColors.textBlack.withValues(
                              alpha: 0.6,
                            ),
                            fontSize: 20.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Spacer(),
                        CustomButton(
                          onPressed: toHealthConnection,
                          borderRadius: 40.r,
                          buttonColor: color.button.bgDark200,
                          height: 87.h,
                          width: double.infinity,
                          child: Text(
                            locale.getStarted,
                            style: textStyle.body.pMBody20.copyWith(
                              color: color.textColors.textWhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
