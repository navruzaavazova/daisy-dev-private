import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class AccountAdded extends StatelessWidget {
  const AccountAdded({
    super.key,
    required this.goDashboard,
    required this.title,
    required this.isSuccess,
  });
  final VoidCallback goDashboard;
  final String title;
  final bool isSuccess;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    final icon = Assets.icons;

    return Material(
      color: Colors.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 11.w),
            decoration: BoxDecoration(
              color: color.bgColors.bgWhite,
              borderRadius: BorderRadius.circular(35.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 13.h),
                isSuccess
                    ? const SuccessCheck()
                    : Text(
                        '😩',
                        style: textStyle.body.cDSBBody18.copyWith(
                          fontSize: 25.sp,
                        ),
                      ),
                SizedBox(height: 10.h),
                Text(
                  isSuccess ? locale.allSet : locale.accountDontLinked,
                  style: textStyle.body.sfMBody20.copyWith(
                    fontWeight: FontWeight.w300,
                    fontSize: 18.sp,
                  ),
                ),
                SizedBox(height: 5.h),
                Center(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: textStyle.body.cDSBBody18.copyWith(
                      fontSize: 18.sp,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    bottom: 25.h,
                    top: 30.h,
                  ),
                  child: CustomButton(
                    onPressed: isSuccess ? goDashboard : null,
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
                          isSuccess ? locale.goToDashboard : locale.tryAgain,
                          style: textStyle.body.pMBody20.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
