import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class MicAccessScreen extends StatelessWidget {
  const MicAccessScreen({
    super.key,
    required this.router,
  });

  final MicAccessRouter router;

  Future<void> requestMicrophone(BuildContext context) async {
    final status = await Permission.microphone.request();

    if (!context.mounted) return;

    if (status.isGranted || status.isLimited) {
      router.navigateToTermsPolicy(context);
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    } else {
      router.navigateToTermsPolicy(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    // final icon = Assets.icons;
    final locale = context.appLocale;
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.1),
                  Colors.white,
                ],
                begin: Alignment.topRight,
                end: Alignment.center,
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Assets.images.backgroundUp.image(
            fit: BoxFit.cover,
            opacity: AlwaysStoppedAnimation(0.8),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                top: 8.h,
                right: 10.w,
                left: 10.w,
              ),
              child: Column(
                children: [
                  Assets.images.voiceEasiest
                      .image(fit: BoxFit.cover, width: 304.w, height: 304.h),
                  Column(
                    children: [
                      Text(
                        locale.voiceEasiest,
                        style: textStyle.heading.cDSMHead30.copyWith(
                          color: Color(0xff08121E),
                        ),
                      ),
                      Text(
                        locale.toCapture,
                        style: textStyle.body.sfRBody26.copyWith(
                            color: Color(0xff08121E), fontSize: 24.sp),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        "\"${locale.walked}\"",
                        style: textStyle.body.sfMBody16I
                            .copyWith(color: Color(0xff7B7B7B)),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        "\"${locale.spendHours}\"",
                        style: textStyle.body.sfMBody16I
                            .copyWith(color: Color(0xff7B7B7B)),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        "\"${locale.spendHours}\"",
                        style: textStyle.body.sfMBody16I
                            .copyWith(color: Color(0xff7B7B7B)),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        "\"${locale.spendHours}\"",
                        style: textStyle.body.sfMBody16I
                            .copyWith(color: Color(0xff7B7B7B)),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Text(
                        locale.daisyUseAI,
                        style: textStyle.body.sfSBBody16
                            .copyWith(color: Color(0xff7B7B7B)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () => router.navigateToTermsPolicy(context),
                    child: Text(
                      locale.skipForNow,
                      style: textStyle.body.pLBody16,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 24.h,
                      top: 18.h,
                    ),
                    child: CustomButton(
                        onPressed: () async {
                          await requestMicrophone(context);
                        },
                        borderRadius: 40.r,
                        buttonColor: Color(0xff0C1B2C),
                        height: 58.h,
                        width: double.infinity,
                        child: Text(
                          locale.allowAccess,
                          style: textStyle.body.pMBody20
                              .copyWith(color: colors.textColors.textWhite),
                        )),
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
