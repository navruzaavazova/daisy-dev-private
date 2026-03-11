import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TermsPolicyScreen extends StatefulWidget {
  const TermsPolicyScreen({
    super.key,
    required this.router,
  });

  final TermsPolicyScreenRouter router;

  @override
  State<TermsPolicyScreen> createState() => _TermsPolicyScreenState();
}

class _TermsPolicyScreenState extends State<TermsPolicyScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final icons = Assets.icons;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWhite,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 9.h,
                  left: 26.w,
                  right: 26.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      locale.termsOfUsageAndPrivacyPolicy,
                      style: textStyle.heading.cDRHead24,
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                      ),
                      child: SingleLine(
                        width: double.infinity,
                        height: 1,
                        color: colors.progressColors.lineGrey400,
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          locale.terms_full_text,
                          style: textStyle.body.sfRBody14.copyWith(
                            color: colors.textColors.textGrey800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35.r),
                  topRight: Radius.circular(35.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 40,
                    offset: const Offset(0, -10),
                  ),
                ],
              ),
              padding: EdgeInsets.only(
                top: 20.h,
                left: 22.w,
                right: 22.w,
                bottom: 32.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 45.w,
                          height: 45.h,
                          decoration: BoxDecoration(
                            color: colors.daisyWareframeColors.lightGrey
                                .withValues(alpha: 0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: icons.arrowLeft.svg(
                              width: 16.w,
                              height: 16.h,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              locale.agreeDaisyServices,
                              style: textStyle.body.cDSBBody18.copyWith(
                                color: const Color(0xff08121E),
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              locale.receiveWelcomeMessage,
                              style: textStyle.body.sfRBody16.copyWith(
                                color: colors.textColors.textGrey700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    locale.email,
                    style: textStyle.body.oRBody14.copyWith(
                      color: const Color(0xff08121E),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    height: 52.h,
                    decoration: BoxDecoration(
                      color: colors.inputField.bgActive,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: colors.inputField.greyBorder,
                        width: 1,
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      children: [
                        icons.icNewMail.svg(
                          width: 18.w,
                          height: 18.h,
                          colorFilter: ColorFilter.mode(
                            const Color(0xff7B7B7B),
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: CustomInputField(
                            controller: _emailController,
                            hintText: locale.emailDomain,
                            hintTextStyle: textStyle.body.oRBody14.copyWith(
                              color: colors.inputField.hintTextColor
                            ),
                            textStyle: textStyle.body.oRBody14.copyWith(
                              color: colors.inputField.activeColor,
                            ),

                            bgColor: colors.inputField.bgActive,
                            defaultBorderColor: colors.inputField.greenBorder,
                            cursorColor: colors.inputField.cursorColor,
                            height: 50.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    onPressed: () => widget.router.navigateToSignUp(context),
                    borderRadius: 100.r,
                    buttonColor: context.themes.colors.button.brandMain,
                    height: 65.h,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      spacing: 4.w,
                      children: [
                        Container(
                          width: 50.w,
                          height: 50.h,
                          decoration: BoxDecoration(
                            color: colors.button.brandMain,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 20,

                                offset: const Offset(0, 4),
                              ),
                            ],
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: icons.arrowRight.svg(
                              colorFilter: ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                              width: 13.w,
                              height: 13.h,
                            ),
                          ),

                        ),

                        Text(
                          'Agree & Proceed',
                          style: textStyle.heading.cDMHead24.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
