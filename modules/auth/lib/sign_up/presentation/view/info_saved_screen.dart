import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class InfoSavedScreen extends StatelessWidget {
  const InfoSavedScreen({
    super.key,
    required this.router,
  });

  final InfoSavedRouter router;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSaved.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  image.done.image(
                    width: 104.w,
                    height: 104.h,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 37.h),
                  Text(
                    locale.welcome,
                    style: textStyle.heading.cDLHead48
                        .copyWith(color: color.textColors.textBrand900),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    locale.daisy,
                    style: textStyle.heading.cDSBHead48
                        .copyWith(color: color.textColors.textBrand900),
                    textAlign: TextAlign.center,
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.only(bottom: 70.h, top: 30.h),
                    child: Text(
                      locale.infoSavedSuccess,
                      style: textStyle.body.cDMBody30.copyWith(
                        color: color.textColors.textDark200,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  CustomButton(
                    onPressed: () => router.navigateToHome(
                      context: context,
                      skipVerify: true,
                    ),
                    borderRadius: 40.r,
                    buttonColor: color.button.bgDark200,
                    height: 71.h,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10.w,
                      children: [
                        icon.happyMainIcon.svg(
                          width: 40.5.w,
                          height: 41.2.h,
                        ),
                        Text(
                          locale.bringMe,
                          style: textStyle.body.pMBody20.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
