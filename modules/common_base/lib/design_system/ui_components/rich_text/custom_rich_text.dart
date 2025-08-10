import 'package:flutter/material.dart';

class CustomRichText extends StatelessWidget {
  const CustomRichText({
    super.key,
    required this.firstText,
    required this.firstTextTextStyle,
    required this.secondText,
    required this.secondTextTextStyle,
  });
  final String firstText;
  final TextStyle firstTextTextStyle;
  final String secondText;
  final TextStyle secondTextTextStyle;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$firstText ',
            style: firstTextTextStyle,
          ),
          TextSpan(
            text: secondText,
            style: secondTextTextStyle,
          ),
        ],
      ),
    );
  }
}
