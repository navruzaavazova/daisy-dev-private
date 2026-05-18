import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({
    super.key,
    required this.router,
  });

  final CreateAccountRouter router;

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  @override
  Widget build(BuildContext context) {
    final image = Assets.images;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    return Scaffold(
        body: Stack(
      children: [
        Positioned.fill(
          child: image.bgSignIn.image(
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 10.h,
          ),
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      locale.signUp,
                      style: textStyle.heading.cDSBHead36.copyWith(
                        color: color.textColors.textBrand700,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Divider(
                  height: 1.h,
                  indent: 12.w,
                  endIndent: 12.w,
                  color: color.progressColors.lineGrey400,
                ),
                Padding(
                  padding: EdgeInsetsGeometry.only(
                    top: 10.h,
                    bottom: 20.h,
                  ),
                  child: Hero(
                    tag: 'aiPetal',
                    child: image.newAiPetal.image(
                      fit: BoxFit.cover,
                      width: 200,
                      height: 200,
                    ),
                  ),
                ),
                Text(
                  locale.createAccount,
                  textAlign: TextAlign.center,
                  style: textStyle.heading.cDSBHead36.copyWith(
                    color: color.textColors.textBrand900,
                  ),
                ),
                Text(
                  locale.signUpNow,
                  textAlign: TextAlign.center,
                  style: textStyle.body.gLBody18.copyWith(
                    color: color.textColors.textStaticBlack,
                  ),
                ),
                Spacer(),
                CustomButton(
                  onPressed: () => widget.router.navigateToNameIntro(context),
                  borderRadius: 40.r,
                  buttonColor: color.button.bgSecondary,
                  height: 65.h,
                  width: double.infinity,
                  isLoading: false,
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
                  navigateToHome: () => widget.router.navigateToMain(
                    context: context,
                    skipVerify: true,
                  ),
                  navigateToBack: () => widget.router.navigateToBack(context),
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
                      onTap: () => widget.router.navigateToSignIn(context),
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
          ),
        ),
      ],
    ));
  }
}
