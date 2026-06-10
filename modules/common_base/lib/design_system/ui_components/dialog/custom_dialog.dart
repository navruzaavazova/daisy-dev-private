import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    required this.bgColor,
    required this.title,
    required this.titleStyle,
    required this.subtitle,
    required this.subStyle,
    required this.rightText,
    required this.leftText,
    required this.buttonBgColor,
    required this.leftButton,
    required this.rightButton,
    required this.borderColor,
  });
  final Color bgColor;
  final String title;
  final TextStyle titleStyle;
  final String subtitle;
  final TextStyle subStyle;
  final String rightText;
  final String leftText;
  final VoidCallback leftButton;
  final VoidCallback rightButton;
  final Color buttonBgColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return Dialog(
      backgroundColor: bgColor,
      child: SizedBox(
        width: double.maxFinite,
        child: Padding(
          padding: EdgeInsets.all(20.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 10.h,
            children: [
              Text(
                textAlign: TextAlign.center,
                title,
                style: titleStyle,
              ),
              Text(
                textAlign: TextAlign.center,
                subtitle,
                style: subStyle,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: leftButton,
                    child: Text(
                      leftText,
                      style: titleStyle,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: rightButton,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          20.r,
                        ),
                      ),
                      backgroundColor: buttonBgColor,
                    ),
                    child: Text(
                      rightText,
                      style: titleStyle.copyWith(
                          color: color.textColors.textWhite),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
