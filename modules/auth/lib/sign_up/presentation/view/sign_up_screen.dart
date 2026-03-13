import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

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

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      widget.router.navigateToCreateAccount(context);
    });
  }

  @override
  void dispose() {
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
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  locale.signUp,
                  style: textStyle.heading.cDSBHead36.copyWith(
                    color: color.textColors.textBrand700,
                  ),
                ),
              ),
              Divider(
                height: 1.h,
                color: color.progressColors.lineGrey400,
              ),
             Spacer(),
              image.aiPetal.image(
                fit: BoxFit.cover,
                width: 300,
                height: 300,
              ),
             Spacer(),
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
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
