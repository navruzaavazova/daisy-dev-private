import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PlatformsForm extends StatelessWidget {
  const PlatformsForm({
    super.key,
    required this.appleFunc,
    required this.googleFunc,
  });
  final VoidCallback appleFunc;
  final VoidCallback googleFunc;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final color = context.themes.colors;
    final assets = Assets.icons;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.responsive(
          24,
        ),
      ),
      child: Column(
        spacing: 8,
        children: [
          CustomButton(
            onPressed: () {},
            borderRadius: context.responsive(28),
            buttonColor: color.button.bgSecondary,
            // verticalPadding: 10,
            height: context.responsive(40),
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                assets.googleIcon.svg(),
                Text(
                  'Continue with Google',
                  style: textStyle.mBody14.copyWith(
                    color: color.textColors.textWarmBlack,
                  ),
                ),
              ],
            ),
          ),
          CustomButton(
            onPressed: () {},
            borderRadius: context.responsive(28),
            buttonColor: color.button.bgSecondary,
            // verticalPadding: 10,
            height: context.responsive(40),
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                assets.apple2Icon.svg(),
                Text(
                  'Continue with Apple',
                  style: textStyle.mBody14.copyWith(
                    color: color.textColors.textWarmBlack,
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
