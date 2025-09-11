import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class EmailSentScreen extends StatefulWidget {
  const EmailSentScreen({
    super.key,
    required this.router,
  });
  final EmailSentRouter router;

  @override
  State<EmailSentScreen> createState() => _EmailSentScreenState();
}

class _EmailSentScreenState extends State<EmailSentScreen> {
  @override
  void initState() {
    super.initState();
    /// TODO: исправить таймер!
    navigateToSignIn();
  }

  Future<void> navigateToSignIn() async {
    await Future.delayed(
      Duration(
        seconds: 5,
      ),
    );
    if (mounted) {
      widget.router.navigateToSignIn(context);
    }
  }

  @override
  void dispose() {
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final assets = Assets.icons;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;

    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.h),
          child: Align(
            alignment: Alignment.topCenter,
            child: Column(
              spacing: 24,
              mainAxisSize: MainAxisSize.min,

              children: [
                SizedBox(height: 50.h),
                assets.happyMainIcon.svg(
                  height: 115.h,
                  width: 118.w,
                ),
                AuthTitleText(
                  title: locale.wellDone,
                  subtitle: locale.weHaveSentLink,
                ),
                CustomButton(
                  onPressed: () => widget.router.navigateToSignIn(context),
                  borderRadius: 28.r,
                  buttonColor: color.button.bgPrimary,
                  height: 40.h,
                  width: double.infinity,
                  child: Text(
                    locale.tReturn,
                    style: textStyle.body.mBody14.copyWith(
                      color: color.textColors.textWarmBlack,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
