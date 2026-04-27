import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class BackAgainScreen extends StatefulWidget {
  const BackAgainScreen({super.key, required this.router});
  final BackAgainRouter router;

  @override
  State<BackAgainScreen> createState() => _BackAgainScreenState();
}

class _BackAgainScreenState extends State<BackAgainScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      widget.router.navigateToSignIn(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Text(
                      locale.login,
                      style: textStyle.heading.cDSBHead36.copyWith(
                        color: color.textColors.textBrand700,
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Divider(
                    height: 1.h,
                    color: color.progressColors.lineGrey400,
                    indent: 12.w,
                    endIndent: 12.w,
                  ),
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: 40.h,
                      ),
                      child: image.backImage.image(
                        fit: BoxFit.contain,
                        width: 250.h,
                        height: 250.h,
                      ),
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                            text: '${locale.backAgainAfter} ',
                            style: textStyle.heading.cDSBHead48),
                        TextSpan(
                          text: '91 ',
                          style: textStyle.heading.cDSBHead48.copyWith(
                            color: color.textColors.textInfo500,
                          ),
                        ),
                        TextSpan(
                          text: locale.days,
                          style: textStyle.heading.cDSBHead48,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    locale.gladToSeeYouYa,
                    style: textStyle.body.sfRBody16,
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
