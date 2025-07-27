import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({
    super.key,
    required this.bgColor,
    required this.title,
    required this.titleStyle,
    required this.subtitle,
    required this.subStyle,
    required this.buttonText,
    required this.buttonBgColor,
    required this.buttonFunc,
  });
  final Color bgColor;
  final String title;
  final TextStyle titleStyle;
  final String subtitle;
  final TextStyle subStyle;
  final String buttonText;
  final VoidCallback buttonFunc;
  final Color buttonBgColor;

  @override
  Widget build(BuildContext context) {
    return Dialog(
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
              ElevatedButton(
                onPressed: buttonFunc,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonBgColor,
                ),
                child: Text(
                  buttonText,
                  style: subStyle,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
