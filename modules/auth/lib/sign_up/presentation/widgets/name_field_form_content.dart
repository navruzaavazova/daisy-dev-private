import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class NameFieldFormContent extends StatelessWidget {
  const NameFieldFormContent({
    super.key,
    required this.controller,
    required this.hasName,
    required this.onContinue,
  });

  final TextEditingController controller;
  final bool hasName;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final hasKeyboard = keyboardHeight > 0;

    return Padding(
      padding: EdgeInsets.only(bottom: hasKeyboard ? keyboardHeight : 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            locale.whatYourName,
            textAlign: TextAlign.center,
            style: textStyle.heading.cDMHead24.copyWith(
                color: color.textColors.textBrand900, fontSize: 36.sp),
          ),
          if (!hasKeyboard) const Spacer(),
          Text(
            locale.enterFullName,
            style: textStyle.body.oRBody14.copyWith(
              color: color.textColors.textStrong950,
            ),
          ),
          SizedBox(
            height: 8.h,
          ),
          NameTextField(
            controller: controller,
            hintText: locale.enterName,
          ),
          if (!hasKeyboard) ...[
            const Spacer(),
            CustomButton(
              onPressed: hasName ? onContinue : null,
              borderRadius: 40.r,
              buttonColor:
                  hasName ? color.button.bgDark200 : color.button.bgGrey200,
              height: 65.h,
              width: double.infinity,
              child: Text(
                locale.tContinue,
                style: textStyle.body.pMBody20.copyWith(
                  color: hasName
                      ? color.textColors.textWhite
                      : color.textColors.textSoft400,
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ],
      ),
    );
  }
}
